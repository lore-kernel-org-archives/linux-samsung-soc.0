Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319477;
	b=sjQeUb3/GrTwbQvcBoAeReTCT9BxqBdZO9rQDv4dGMrliagdRCNm+Nos4ysfy2LtfV1B
	 Rmynw17jhZD60IOymi3BAJJq5ideLeaI6Lyk/QFNZmPW2Bwk9qQm4LyWtezqBvuse9Gap
	 u7T6Q+RKXq1hOj/ipSyjmIBDV51BThlh8ECHVhy5xgh9RU0f1SyPcPOpJUQ71N9bTbACe
	 pbrdQk9zTwk6tFNyFywIHc3hvoxdBKqITJs+uGWlWh7TK/FsqiuS19D6Pv3mCPa+na69l
	 nia8X3SnRhtm4svVkZb+PT7pZP6FQjerJHYnEGB3gNVbhVe6NvHsDTqBsPi59i5S3tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
	b=SXbcfOr/oUuz7GRB3apqmDh9Lo2iPYq09utl6aPfuSbnscRqvj3bw10/o76dQbOaKNUY
	 NDCLVK16x8rp7g0eTo8BUhUMN+AUUz1mm4uqkrqn96TiMoEKw0xvjUeSYQFGwoD6CRpyn
	 yJEh+Md3bVVmCkJb19Mzm7QPVLwVu0ikTj9pbooVGWqQwIoPcBJsTYvnQIb7a+N653moD
	 0wpwfTXDBUAAjtpJV/wi73uRmpj13BAbilCDdJa6hdl17eaMWH/kPaVIi0EL136aypWU1
	 Bf3Cx31UOjAQXSFck85sPXiemEriDgE3W6Naqo6uSo7T0iylHRhRumWoogQ3iGh3MsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="BdcmKF/D";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B826E606A337
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B826E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BdcmKF/D
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso174266a12.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 23:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319476; x=1797924276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=BdcmKF/DLWnJd1mZPWTZ54n61uXrZx/6/VB7FQMyp8f5QR3cn3A3jpvcaDEkiznpWv
         jFp3GYewD1C2UkRmD0VaFn1nwImeDqX8fgpUVj7zZy4EisGW3Q8O2JRxOfM06/yo+5zo
         wwJzK7clCYhBdOjNkhzQcOj+DKFOM7EEzYoxo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319476; x=1797924276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=mviCHH9rpxx1wjHfNK7tSyFeIpBmXAkbBemlRKPH+1VBWdyRraIUsKhFBVDoCTt5Yr
         0Hei59D8JLN5k/SRQ/TrBOt8m9ItoqOWjCvkIwgOsUXH++bIlcoeQ/Wtk1EnyWScEhDg
         RxeaSSGsk74NgciGgN5EALwJ++C/aRJbNRgvRvNkIWVFbF3aaQ+CeRgiig0YO+BHU2lt
         xO2w8OH/PiIEleu2Ry3IeX5vSNKP29s5zUueSS8Z9dyzW7c4Q2Hum7FJ0rPeg18aNAae
         fBco/J2S0Oat61vN1CR3X1WoNDfJ7CpPZxIArrKagyMbwgMl7Ljx4m/9ZNkeBRjhqkpY
         +A3Q==
X-Forwarded-Encrypted: i=1; AL+hErHaRMFG3rxNw2GMW2fFSW3aQITDN/vFdLi8s38lrMrpX7Bgg2TAlkIA3s/bw36SmDYj+qmJdARQRGD0FfkHSyjZwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIV75HlRwLOTj/4qK4sOYhyAIildpHvjkEXgWWnU1Kvsju/5fu
	zPB0ySkXuCTI4bJQQVg74l54GDh61td+RmU6BSZfE568sYlUOo9nh85z8chIGx7SQA==
X-Gm-Gg: AZFdTZeeWBntybG4BQyKbESqD5bS1mWDXLygzkr1fP1ETNRtPd7F15+KgXZnXhqkgoy
	rTMExfbbuzjt9QG9s+6Y12Xp/Fgmbi4tXa9bxdPw8zFVQ99O+skpmkXRLVV0/anJpqqllgQTxIG
	oK+Xe0x289Bg1DiKqAW8agNpnVvqEK57Tyt8iRfnoE6guEDQxmGAk1Lm3w/jG8Ku/U1qkuWtgDE
	B03EU4/er7xftrdomHJXqt4k7htH5HiYpRJYjKEsxwgu2GwuLYApSU+o+iIlSz7WfKIdUswFVZz
	w+pLouSGX4c0N/i1WLLLhGeJYPq/AIAx8QRaUzajVUR8E03HMErEO9fN0kSjpEtWwj0J4PzYO2x
	iVzMmQQUPH8/w5WhysWTSyDlssuHNcMmf088waURgHslHTQC4uK/EnHDPQnJI0lkUIHHMxHoncV
	+KS4kzeBzZAyZtbNaNxC+6o+oD6V7CimkzJ1uoTbM3FR+DgndhK3lW1oA2RyD8vnHdPTcJ7/qLf
	mnBqvB/JdvvdngvFJaJ6uxZ9SW1q9pYD/j3gNCUnBXYQWDRmJweuZAHln1I7R4Qso9WnrE+vgt0
	7rTXpRG9cOpONcHFGtzIyP/nJoAyHwq5rUBXzbUIE5I+AYRg2tD09iqP5sDJPX2xaa0BxeWx8ck
	dfMhnpw==
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b8e9fee66dmr7058522a91.30.1797319476029;
        Mon, 14 Dec 2026 23:24:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934b95e13sm2057261a91.5.2026.12.14.23.24.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:35 -0800 (PST)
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
Subject: [PATCH 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Tue, 15 Dec 2026 15:24:14 +0800
Message-ID: <20261215072415.2975393-4-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing checks that the framebuffer contains at least two
complete scanlines in both the luma and chroma planes (fb->height >=
2 * vsub, i.e. 4 lines for 4:2:0 formats). A linear NV12/NV21
framebuffer with height <= 2 has only one chroma scanline, so
VP_BOT_C_PTR points past the chroma buffer and causes out-of-bounds DMA
reads or SysMMU page faults (and height < 4 leaves VP_IMG_SIZE_C with
fb->height / 2 < 2). When using drm_gem_fb_create(), a 1-line plane also
drops pitches[i] from the (height - 1) * pitches[i] + min_pitch +
offsets[i] GEM size check, leaving fb->pitches[i] bounded only by
UINT_MAX - offsets[i] and widening the out-of-bounds read to an
arbitrary 32-bit offset.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than
2 * fb->format->vsub. Requiring at least two scanlines per plane keeps
both top- and bottom-field pointers within the validated GEM buffer
bounds.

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
 drivers/gpu/drm/exynos/exynos_mixer.c | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..c10463389d90 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,42 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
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
+
+	/*
+	 * Interlaced VP scanout programs VP_BOT_Y_PTR and VP_BOT_C_PTR one
+	 * pitch past the top field. Ensure both luma and chroma planes have
+	 * at least two scanlines so the bottom-field pointers stay in bounds.
+	 */
+	if (fb->height < 2 * fb->format->vsub) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u too small for interlaced VP\n",
+				  fb->height);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1165,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

