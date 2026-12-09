Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808470;
	b=dtWKx+laqIPy+RVT3L82yKux163UOPMHgN/LkMgtlWq72r7YrqwqN+cHMkv8lyE2Is6i
	 PvnVKd3glY5IBOiKT8M12JTK/E9Rje1C8qgiXKUf4zpSCKG5/TLkPYxRxVt/P2yHaWime
	 jfirdswJeeC4iBghsdA0/N+eYZb5Wf/u0GO2D7ReNlaHbMshUcc9bDPF5WhZiIoBlHm+6
	 n+ViKypT5x5XZUPdmBG3IZdrYumElZL0+fiFzgBjBOkyRMtsH8j90teQZJOc14oisS0LV
	 wDwM/uUG84k2je1U6oycMVDAThTnmkYpAwd9svPrOeOsLE+EUXUSx2aicrR2HQRuqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
	b=r/HTZ4k2dXI9XdpTVIuDcl0XsBvVvptM9qJ+JvnyRtO7nzdIBqidgwzGIuNkMjflHcFK
	 QGKg84mJKRDGHfE92SrEIHukYcIDu09/NF+qcpfNmZ/Si+ulzOF6xN1jnLoPq/mHtokHx
	 27dSr5sR805CWkPkjEMaUb+qR+g1k3Ie0e5KN/uEVxKfBlZ4EcF06KnEljnrtSzIG8gP0
	 WR5xy4IAKtpCXOChH9kZ2Lxr1ymSw4RsXD1uIXlpK6PgWf90+t7Hwjq/SYpUyxIBP0Vf4
	 UkDD+nhS4J1nJLHZ6fs+fBJCpxVbHVeiS/GMwM5haT1YC9m6mfuYY0ULzpskPjKwmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hwFw4I+l;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00D3606A32D
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 09:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hwFw4I+l
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc758830601so421291a12.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 01:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796808469; x=1797413269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
        b=hwFw4I+l0j18jdMQ4ysTULpJyukFR2RolQsMkbZ6Sfojf5jtLyAzy6R0WGS7ZhwQiU
         pGdKQ/x0Zix3f0Ohx5ogYG9ciJToduBylOEsxAY/Alx4eZn2ItVROBUkInhUX23bKbrX
         ZNruNRgmbNz7aB6NaJp4RMvbbzbUaC0GrSG2c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808469; x=1797413269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
        b=soOvkeJKcqyxBozaHDmdoeAtW4DvgP/EPSpvf5pA59JPkG0yh57zWOWmD2upzqNzz8
         laV8hVnFBmhwF6wJg0isc+cOhzimIfzg/ncrX+J81/nQ8H0vSDzzC30uzCIVKlIekHqN
         DemLBlVLZ259Ipkde7ddbWxYng2FjP/belx61D/1wcTkYy/E0ax+imS7hs8ZNoEwyT+K
         +S2aXRvTdy0xBrFb8pOJ/sWQ5HOJLqqqYxPBDXFG6nOc0wHqqftPmec7Et1WdxPqPkuQ
         RiToCOV5cXJ9pIXpCF4pC2rG2+MTevqUznVWvqPKcJtmrST4iMrPGiEGlk2vrpUuVhUj
         SGZg==
X-Forwarded-Encrypted: i=1; AL+hErFODiFZ3SBykpL835mO11OYl+xl6Sclng8jVAhl50/PFRx2X8BS56P1wgvM/MkBSD21fJUBUhQJ1UFotVKJeiCntA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8OTDBPXofpGcTwmKjSlRasQCs6C/xNoJhv7PsZ1MlUada/QAbt
	dDRoTBVZRrZsWOp67yscsHajxOrRQSBGHWdjg4OWl0OzxKdy0+pdkj9eDQhJG3RbGg==
X-Gm-Gg: AZFdTZcEOz0zzhF3xOacS32NtdsnpaWTCiYqLcw4gYeJxusz6kDxcJulYKzQpAFugUV
	LiMqhKKAUOezz5bT4Lte8b0gZi2FctAACacA0gCExUMNmz9vh9D3Dq5ltKof3psPVx0QmGaczCA
	kfUjCfAUo5XVGIIHCzRnCabLaoXUj5J/l6mUcso30SFSJ7xN712MUBWREYB6Ib7JXtw/9JURZ7C
	CRKrz3Fjyf4Qs5Fy/TYV/vnIUr2RSYbwxp+8Fz1zfRny6cYuOy1H0gPUmP98X55sobkkJlbmGjt
	5LPmIUy6yrrm70jPUNflGLfpJy8VsIdZl+xWzIh5hi81SPLRXR2EXujB/aYjnvMW5abIMoFxjJK
	RNSHxrdZ677iGZnF6J1e8+xim7RVUcPesy+hzW2HWP9jMTa/fQhP/hsEiTKhJeb6VoIv9wOMx42
	NDy8ZhI/KqFmemox5JtOuyGWs4XtFcZdQeF6l99TQZTYQXzooyyTEuqm91ieRaBnhiAIB+/nvVM
	HSigVKmnA7XeNRMkZq15ItkO44Zt5LTy647yr9+2U0eTBjsQLHLKJAzX2mJ0eKWQqvO7j0Ps1vz
	AnCQ71pBQxqToWtDD4aX48GEnKXaBDtxTGKoerZedssDH5ZD1duzRP422LvG4brN82cYEAgqiav
	7VDHRcA==
X-Received: by 2002:a05:6a21:2d08:b0:41b:597b:1b15 with SMTP id adf61e73a8af0-41c5b3e44c6mr2210470637.45.1796808469273;
        Wed, 09 Dec 2026 01:27:49 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:b39e:9926:75b0:82ad])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce1747951fasm1150648a12.7.2026.12.09.01.27.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:27:48 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: Switch to drm_gem_fb_create()
Date: Wed,  9 Dec 2026 17:27:40 +0800
Message-ID: <20261209092741.3169037-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

check_fb_gem_memory_type() in exynos_drm_fb.c is dead code: both
exynos_drm_gem_create() and exynos_drm_gem_prime_import_sg_table()
already forbid EXYNOS_BO_NONCONTIG when IOMMU support is unavailable.

With the planes now declaring their supported modifiers during plane
init, drm_gem_fb_create() handles format and modifier validation as well
as framebuffer creation using the same drm_gem_fb_destroy() and
drm_gem_fb_create_handle() callbacks. Switch exynos_drm_mode_config_funcs
to drm_gem_fb_create() and drop the custom framebuffer creation helpers
along with the now-unused IS_NONCONTIG_BUFFER().

This cleanup and commit message were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) after manual verification
of the dead-code check; not runtime-tested on Exynos hardware.

Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
Hi Inki,

It would be great if you could include this with my other patches. This
makes my planned conversion to GEM DMA cleaner.

Depends on "[PATCH v2] drm/exynos: Set supported modifiers during plane
init":
https://lore.kernel.org/all/20261123072455.2221408-1-wenst@chromium.org/
---
 drivers/gpu/drm/exynos/exynos_drm_fb.c  | 131 +-----------------------
 drivers/gpu/drm/exynos/exynos_drm_gem.h |   2 -
 2 files changed, 3 insertions(+), 130 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fb.c b/drivers/gpu/drm/exynos/exynos_drm_fb.c
index 4cff2b2b630f..e73bf05e68a2 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fb.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fb.c
@@ -8,140 +8,15 @@
  *	Seung-Woo Kim <sw0312.kim@samsung.com>
  */
 
-#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
-#include <drm/drm_crtc.h>
-#include <drm/drm_framebuffer.h>
+#include <drm/drm_device.h>
 #include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_framebuffer_helper.h>
-#include <drm/drm_print.h>
-#include <drm/drm_probe_helper.h>
-#include <drm/exynos_drm.h>
 
-#include "exynos_drm_crtc.h"
-#include "exynos_drm_drv.h"
 #include "exynos_drm_fb.h"
-#include "exynos_drm_fbdev.h"
 #include "exynos_drm_gem.h"
 
-static int check_fb_gem_memory_type(struct drm_device *drm_dev,
-				    struct exynos_drm_gem *exynos_gem)
-{
-	unsigned int flags;
-
-	/*
-	 * if exynos drm driver supports iommu then framebuffer can use
-	 * all the buffer types.
-	 */
-	if (is_drm_iommu_supported(drm_dev))
-		return 0;
-
-	flags = exynos_gem->flags;
-
-	/*
-	 * Physically non-contiguous memory type for framebuffer is not
-	 * supported without IOMMU.
-	 */
-	if (IS_NONCONTIG_BUFFER(flags)) {
-		DRM_DEV_ERROR(drm_dev->dev,
-			      "Non-contiguous GEM memory is not supported.\n");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
-static const struct drm_framebuffer_funcs exynos_drm_fb_funcs = {
-	.destroy	= drm_gem_fb_destroy,
-	.create_handle	= drm_gem_fb_create_handle,
-};
-
-static struct drm_framebuffer *
-exynos_drm_framebuffer_init(struct drm_device *dev,
-			    const struct drm_format_info *info,
-			    const struct drm_mode_fb_cmd2 *mode_cmd,
-			    struct exynos_drm_gem **exynos_gem,
-			    int count)
-{
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	fb = kzalloc_obj(*fb);
-	if (!fb)
-		return ERR_PTR(-ENOMEM);
-
-	for (i = 0; i < count; i++) {
-		ret = check_fb_gem_memory_type(dev, exynos_gem[i]);
-		if (ret < 0)
-			goto err;
-
-		fb->obj[i] = &exynos_gem[i]->base;
-	}
-
-	drm_helper_mode_fill_fb_struct(dev, fb, info, mode_cmd);
-
-	ret = drm_framebuffer_init(dev, fb, &exynos_drm_fb_funcs);
-	if (ret < 0) {
-		DRM_DEV_ERROR(dev->dev,
-			      "failed to initialize framebuffer\n");
-		goto err;
-	}
-
-	return fb;
-
-err:
-	kfree(fb);
-	return ERR_PTR(ret);
-}
-
-static struct drm_framebuffer *
-exynos_user_fb_create(struct drm_device *dev, struct drm_file *file_priv,
-		      const struct drm_format_info *info,
-		      const struct drm_mode_fb_cmd2 *mode_cmd)
-{
-	struct exynos_drm_gem *exynos_gem[DRM_FORMAT_MAX_PLANES];
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	for (i = 0; i < info->num_planes; i++) {
-		unsigned int height = (i == 0) ? mode_cmd->height :
-				     DIV_ROUND_UP(mode_cmd->height, info->vsub);
-		unsigned long size = height * mode_cmd->pitches[i] +
-				     mode_cmd->offsets[i];
-
-		exynos_gem[i] = exynos_drm_gem_get(file_priv,
-						   mode_cmd->handles[i]);
-		if (!exynos_gem[i]) {
-			DRM_DEV_ERROR(dev->dev,
-				      "failed to lookup gem object\n");
-			ret = -ENOENT;
-			goto err;
-		}
-
-		if (size > exynos_gem[i]->base.size) {
-			i++;
-			ret = -EINVAL;
-			goto err;
-		}
-	}
-
-	fb = exynos_drm_framebuffer_init(dev, info, mode_cmd, exynos_gem, i);
-	if (IS_ERR(fb)) {
-		ret = PTR_ERR(fb);
-		goto err;
-	}
-
-	return fb;
-
-err:
-	while (i--)
-		exynos_drm_gem_put(exynos_gem[i]);
-
-	return ERR_PTR(ret);
-}
-
 dma_addr_t exynos_drm_fb_dma_addr(struct drm_framebuffer *fb, int index)
 {
 	struct exynos_drm_gem *exynos_gem;
@@ -158,7 +33,7 @@ static struct drm_mode_config_helper_funcs exynos_drm_mode_config_helpers = {
 };
 
 static const struct drm_mode_config_funcs exynos_drm_mode_config_funcs = {
-	.fb_create = exynos_user_fb_create,
+	.fb_create = drm_gem_fb_create,
 	.atomic_check = drm_atomic_helper_check,
 	.atomic_commit = drm_atomic_helper_commit,
 };
diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.h b/drivers/gpu/drm/exynos/exynos_drm_gem.h
index 3ff9fa9955ea..c4c6ebb24140 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_gem.h
+++ b/drivers/gpu/drm/exynos/exynos_drm_gem.h
@@ -13,8 +13,6 @@
 
 #define to_exynos_gem(x)	container_of(x, struct exynos_drm_gem, base)
 
-#define IS_NONCONTIG_BUFFER(f)		(f & EXYNOS_BO_NONCONTIG)
-
 /*
  * exynos drm buffer structure.
  *
-- 
2.56.1.987.g2ec0ab4260-goog

