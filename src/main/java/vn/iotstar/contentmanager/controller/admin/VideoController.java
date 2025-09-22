package vn.iotstar.contentmanager.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.contentmanager.entity.Video;
import vn.iotstar.contentmanager.service.VideoService;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/admin/videos")
public class VideoController {

    @Autowired
    private VideoService videoService;

    @GetMapping("")
    public String list(ModelMap model, @RequestParam(name = "title", required = false) String title) {
        List<Video> list;
        if (StringUtils.hasText(title)) {
            list = videoService.findByTitleContaining(title);
        } else {
            list = videoService.findAll();
        }
        model.addAttribute("videos", list);
        return "admin/videos/list";
    }

    @GetMapping("/add")
    public String add(ModelMap model) {
        model.addAttribute("video", new Video());
        return "admin/videos/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(ModelMap model, @PathVariable("id") Integer id) {
        Optional<Video> opt = videoService.findById(id);
        if (opt.isPresent()) {
            model.addAttribute("video", opt.get());
        } else {
            return "redirect:/admin/videos";
        }
        return "admin/videos/form";
    }

    @PostMapping("/saveOrUpdate")
    public String saveOrUpdate(@ModelAttribute("video") Video video, RedirectAttributes redirectAttributes) {
        videoService.save(video);
        redirectAttributes.addFlashAttribute("message", "Lưu video thành công!");
        return "redirect:/admin/videos";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        videoService.deleteById(id);
        redirectAttributes.addFlashAttribute("message", "Xóa video thành công!");
        return "redirect:/admin/videos";
    }
}