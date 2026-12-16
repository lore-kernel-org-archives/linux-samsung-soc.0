Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410802;
	b=WWlEFl1EmrSEKmawceDRN7kzbWRxltYG19ygqrFxsuaihZqX2QNdL+KMRgssHoNGOTpH
	 qaU8/Jyl5cuVjh5vFLwmGTdptnB7UTg+4skhLSPt6NWlMBZnmZk8VDjjFf6PcrJvG4rib
	 WNbXL1M7Ax2pAMMAQ1kB0GsDDCL1a33LMwC7uEQzC+U1FUw7R93+IN1oBd2ct871V20Nt
	 ZpizllIfjPtyLoFH4o6vfVYd5vzeGcoFUnd2o1l6UBweaiDKI3/A9OmhHyRs+LsKrIFf2
	 0rFVY7/TVBnM6vT9TRH6LvIKREQTVlHUWFVFMZEGxVezXFol4CnDzPwNYFcOMJAL6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
	b=R7XSeskic4shB7gfJJng1ViUE703TBWz6CdwQQNHcupbknHY6R7pXCwEVWDRFey9JhZA
	 2ME5Kn3hLEi89JphhwTzbKZMzncA7b2aiFSSJ5DhcHa2Jpy0jCXwlnHwF1bce5BJLjqsz
	 qb0TYo4N+4bvNRxuvVm4SlqI2j+i1Tgw9miXIVb4rs01NkntlOG1w4aaJM5SnkZha49NH
	 n+kbe4j3BU7m3W3YX1qCRYk9MI+v2s2HxJhAPEB80GX362HK94ALde8Sc6muXE8W96KK0
	 Rtt+YMr5ZsDbcZk8Zp9Ya+nPI11+a30ZX9tLpoF6ApWn81LdWEBDRNaBhlmG91Fjlqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bv7ooR8c;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC31606A31F
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 08:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bv7ooR8c
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1167579a91.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 00:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410801; x=1798015601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=bv7ooR8cSv7OHq9ynEyw4iqHGWHNdGhFeviyUZsvQjJ4P7Bogb5XVhHQ5LVZ3okdSG
         9Z2kAJuCUNJRpWxTH/+jUuRw9ex2/SUnzkZ9KnI0cpTmtHmPC6hjc+5DGH+Xkqe5TqPl
         eOTWF24YoYnawkzn/8vjUT7tmxh9pdRdPZ0Jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410801; x=1798015601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=rNul6ExeisesKZJEWIodEIwkUPiuQw+8yxtTj5AiGKVnDPJHMV4YWLNh5W5D8givFY
         u8kmKYLs785BZS5HIFvFSNjtUS8FYiqu/k4MVv38843oNNYmC+mnJjDBcoV3JI69F94k
         A9WWzIf8JXSADYSt3eqA/B4v6Sf1lS6+jzSC8EOGb30wDBlYoqp2eSDKYOsPRxxxs1dV
         UqLh8Iy3Z2FfpBbfpg+/dHdWZV8p1svcizZxFbpuopkkdOqa1hjrIjqxfDGu/RM2idAQ
         whSrL3hhlFJimRRMbmXXBTi7lHKBX0s3omxwJ0RBEJ4vmnZGqwdQ3gW+8jAnBGFHTXSd
         n+xQ==
X-Forwarded-Encrypted: i=1; AL+hErFgLiboVM6gXeo1qRr6ezFpRVyAzCxYRjuL8o5sLww0r8cRjhuOmS5AnEfEi2Jk0SB/fDx16AHOMsUTOls4r9dWdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMTIqgXPWfG0Y7a6CqzIF/SqEU1wIwLEaEJ+72+gJwoN7KMFUm
	NAT5ATPkQmNV9NdSoSa5ynQzQOZDWqTlSy/5N8/YG4F5vkK4dfzvUzaHr/6Z0UceXg==
X-Gm-Gg: AZFdTZfmqwohXI1m/yJtacD7zFNXPmDfp2G5pVA9hea1TThMRSrfbS/cbFsMuri2pkW
	C2AxXlLilv4/bLwx00wIW9nAb0bJ7at41xw3OUKN1p3/Z/W+bvSukEfY5wi4hFAOQSwf0nY49oY
	qAjRtvLWMUPBNQxE3Zkl5sUiZ0DUNha6K/+odrMQhwtFYco7d/hDdNS+cv+qFAIAxbKs6CqhEDs
	4xLSdEregtAK+sNMnSfs1EgpmVrKEb1PTnDok0yiynxE6o7QZ7P/BHYnnr8Paktwgd3J9Hfk9Oy
	QXzrj3SLRlExPxbnXtokZy6iL4RWxdiDmEzNyyVZjIm/Q2zZPimQ0IExOK+Ur8nzTFmxQqDRcE9
	Wx90UZ8SvC7zIqv3CxucmccQkFDuczyZKcb73D5beXIbRRWR76rpuXKcSsTRf+z3dMQptn+MKji
	WNlH2jlpB+nbv9nD9AenfynhWc9f+eNZLenAtkidkKYY2+0wG8UGoKSKmp8a0UMtP+j9PRikYUW
	Gk9OpEuuWgx0ljU6aWcsJuShtsjbQUHqAq3OqOz6AmHNGL6V/z4dJSJXO8RxYb1JpwVsbpT4h1y
	UhlJOqZuST7gHyiJlFUsRzZFMiuYqq83Vuf5HcmIlXt9Y//qwARsdyoA89kSBIM2rR+h02z5Q87
	hIKH47A==
X-Received: by 2002:a17:90b:2704:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b945e67672mr1963705a91.3.1797410801335;
        Wed, 16 Dec 2026 00:46:41 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94580ca11sm2192807a91.0.2026.12.16.00.46.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:40 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Wed, 16 Dec 2026 16:46:20 +0800
Message-ID: <20261216084621.861491-4-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() enables VP_MODE_LINE_SKIP (a
stride of two scanlines per field row) and programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing validates that the framebuffer height is a non-zero
multiple of 2 * fb->format->vsub (4 lines for 4:2:0 formats NV12/NV21).
When fb->height <= 2, the chroma plane has only one scanline so
VP_BOT_C_PTR points past the chroma buffer (and fb->height < 4 leaves
VP_IMG_SIZE_C with fb->height / 2 < 2). Similarly, when fb->height is
4k + 2 (such as 6 or 10), the chroma plane has an odd number of lines
(2k + 1, rows 0..2k), and with VP_BOT_C_PTR at row 1 and line-skip
stride 2 the bottom field reads chroma row 2k + 1 past the end of the
chroma buffer, causing out-of-bounds DMA reads or SysMMU page faults.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than, or not a
multiple of, 2 * fb->format->vsub. Requiring an even number of scanlines
per plane ensures both fields read an equal number of lines and stay
within the validated GEM buffer bounds.

This fix and commit message were drafted with an AI coding assistant
(Antigravity / Gemini 4 Neon) in response to the Sashiko AI review
report. Compile-tested for arm64 with LLVM=1 W=1; not runtime-tested on
Exynos hardware.

Fixes: d84083268bd7 ("drm/exynos: added hdmi display support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-258431@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..4086bf0bec0d 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,46 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+	unsigned int v_align;
+
+	if (!test_bit(MXR_BIT_VP_ENABLED, &ctx->flags))
+		return 0;
+
+	if (!(state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE))
+		return 0;
+
+	vp_plane = &ctx->planes[VP_DEFAULT_WIN].base;
+	plane_state = drm_atomic_get_new_plane_state(state->state, vp_plane);
+	if (!plane_state || !plane_state->fb)
+		return 0;
+
+	fb = plane_state->fb;
+	v_align = 2 * fb->format->vsub;
+
+	/*
+	 * Interlaced VP scanout sets VP_MODE_LINE_SKIP and programs
+	 * VP_BOT_Y_PTR and VP_BOT_C_PTR one pitch past the top field.
+	 * Require the framebuffer height to be a non-zero multiple of
+	 * 2 * vsub so both fields read an equal number of scanlines and
+	 * never read past the luma or chroma buffers.
+	 */
+	if (fb->height < v_align || fb->height % v_align) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u not aligned to %u for interlaced VP\n",
+				  fb->height, v_align);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1169,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

