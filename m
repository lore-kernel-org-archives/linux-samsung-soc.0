Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796514288;
	b=2JlgToLmpJ6R+nsdrInp/7nOYI/5fGwD/XsrUDclASCg3j3I9HhKs8c8396Us33rSCMz
	 ARyYbnUHifGRc64LWMZsR1nmzIrCayEVdPrnhB+w5GKHb+Z97lpKnPy256QUWZscbvtxw
	 hP4N5kLGmaflaX3vzHtvnIU3Og4AgEmkQFK2YdeNMOknuQ2piF8qrx2r2LTRA5Ps1oNaR
	 66aRBNOj0PVH1gcCk9W+F01rL01D12pVRM9g9jZPLwU3ya5jkvTafNg6WthnKMLSJQnjU
	 5f4ZHQfMf1P921ysmTY/dHsvkFD1LG+WzxWKcVFUnDMSjXh6tlST3xJplNDgPAvoWHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514288;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nVapfII4LGSXpFNGhc0hi1Z90Z+JkHHGxOOAw3d5Tbg=;
	b=IXAiU4ZY6YmnQ6se5COagoaMURuZik+N9aI2IAvDeAWi74Rp0BVImOOnbfj5V46rMJri
	 3HTInLUsqvPNCdEqaq8w7HaM3HLRjAcqgw/RzlYpyZJMyAgNHE1MnDweB3xibKcTUGZ5Q
	 j4/fnIhzO3v4Uvqsr/OEtbjhxVnK9FUxDfutUYKVgb7GXLZz3MUPJZSxCiYGTV5B9Ny1j
	 8dvnuRNEh4ju4YgtnYs1yrYk8TOHtaUcYWy8ey0K9IJ16FozthuV5QKSrqEjM8V3OSfHx
	 xnFYvbbJCf0LBIUiLPK1Mi8aTUaMtII7oF6rGK+lBIJLqdpC0sRkd1+WXFR0EUxE7+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCsBs+4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F97606A338;
	Sat,  5 Dec 2026 23:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCsBs+4Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796514288;
	b=rneVFYDz+ToqjID6IMl+LWI0k87T7boir/svkHQurU5P4Yvpf83ShhpEuuE2B9MqLKK8
	 Gxwt5KP73EY9afcC1O8h/WOl8ADq3Bx/72ZNhue7rR3GQPRUS0yKhnvl4hKh4CiyvRDrM
	 EpDcxN/xceJ2IhRspR3IsYI9MrSw2QZ3dhUTAQg59Kv0g1txjjUooqQpPRqleHJB1JKAl
	 1EAvYF511PGurFnhW05+dHfPRLMm/97d+cHrUXMX3pT/FXUpz3Tu6mDpw3eXm+x4PWI9H
	 sV2U7N2pHVV8Um9t/oy6qanTjkYYOWjxkTudvCtv/UZtrscsOJCeJo68HqfQYg8fB1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796514288;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nVapfII4LGSXpFNGhc0hi1Z90Z+JkHHGxOOAw3d5Tbg=;
	b=VXNS7JnCzVzoV5NUXaKgXBLUGarSteAUgrG1f9FLGiznB5XeYpjm1DYU+p970vw3Zhyq
	 kcyShx7Ue8HArI3lT/jE9YBe4Q0hefpdvbU66Y5C4+DJ5inyzVUYfoGbJv53UWABikEgE
	 9vBBqSZN7dRF2dZojyUOhM2bsh79yFFPt390rvTg0dWDorlyEvGiaak6ZO34deuJxtpRR
	 TAqq2z/9hBbgjcgzyFOip9kYBlnIfJtjfcVFSZEkI4saAf8ZabaAKoIYIW9mNVHn6BrE0
	 dqYggdliipq0BMbVVregc9OoBzHiwo6TyyrUXx8r2HWybSIqlYgmBfEJy75VNAwYX4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C62D1F00A10;
	Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514288;
	bh=nVapfII4LGSXpFNGhc0hi1Z90Z+JkHHGxOOAw3d5Tbg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jCsBs+4QsJz8BPzVVf611m0/p5sgpbXwokgc0CRmOkt6BUb5aXYkOiYWkv1zeftjl
	 uoVyruj6AbLZG+lzeyMiSNQ2sYdrbzhAmRWhclYw9acL4dk6w5B32M577BBE4zdBbX
	 yt5xUYjfz2i6fP9u9J0Ww7Zr6tSMP7YNcxtrHZLMPvmpSZE1fknpDs2/N4U5+QNf9I
	 79IIcFqhtcLd5vggp+b5eopGnI3eDhhKRKfEDASIcH1CAYf0xv3tjqSFaYPdCeCw5K
	 O9MpMp34RvzUYhSRAGXEvheqDVEBDfxcaZyGj+ZVeF7rJy4AhBCJ/JycvfMm1Fyw5F
	 19etk2nGOm6fA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D91CF50509;
	Sat,  5 Dec 2026 23:44:46 +0000 (UTC)
From: Alexandre Marquet via B4 Relay <devnull+tb.a-marquet.fr@kernel.org>
Date: Sun, 06 Dec 2026 00:44:26 +0100
Subject: [PATCH v2 2/4] drm/exynos: exynos_dp: change poweron/off to
 encoder enable/disable
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr>
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Douglas Anderson <dianders@chromium.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 Lukas Timmermann <linux@timmermann.space>, 
 Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>, 
 Alexandre Marquet <tb@a-marquet.fr>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796514285; l=3404;
 i=tb@a-marquet.fr; s=20261023; h=from:subject:message-id;
 bh=0Z+R+nkOPc/CAhriP1wyNpnQD4IUHKLcZnhLfampdNk=;
 b=GfCxS2xwXlDOzs/Uc0SUl9f6rGlGn1yF2gMoTOT5G6dUU65og2STBhwFf/frj9J9xILuxwNYW
 T1cQBFBhqi/C9MQG900LEG0eQb6hKetNkrew/4248mmSdaoNWUIG9sn
X-Developer-Key: i=tb@a-marquet.fr; a=ed25519;
 pk=zVRSO6FDK46rqmeA2GuzAhM24eFlUq1QpmXi9/KCFyk=
X-Endpoint-Received: by B4 Relay for tb@a-marquet.fr/20261023 with
 auth_id=1334
X-Original-From: Alexandre Marquet <tb@a-marquet.fr>
Reply-To: tb@a-marquet.fr
Content-Transfer-Encoding: 7bit

From: Alexandre Marquet <tb@a-marquet.fr>

Current functions exynos_dp_poweron()/exynos_dp_poweroff(), that
supposedly powers on/off the device, actually only enable the encoder
clock. This causes issues where poweron() calls fail silently in
analogix_dp_probe(), leading in some cases to a state where the encoder
is never enabled but the rest of the driver assumes that it is.

This commit fixes the issue by moving the code enabling/disabling
encoder clocks from the analogix DP bridge platform data, to the DRM
encoder funcs struct (exynos_dp_encoder_helper_funcs).

Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/gpu/drm/exynos/exynos_dp.c | 40 +++++++++++++-------------------------
 1 file changed, 13 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/exynos_dp.c
index 4db7400c8a232..e6c43bd0018ea 100644
--- a/drivers/gpu/drm/exynos/exynos_dp.c
+++ b/drivers/gpu/drm/exynos/exynos_dp.c
@@ -43,39 +43,27 @@ struct exynos_dp_device {
 	struct analogix_dp_plat_data plat_data;
 };
 
-static int exynos_dp_crtc_clock_enable(struct analogix_dp_plat_data *plat_data,
-				bool enable)
-{
-	struct exynos_dp_device *dp = to_dp(plat_data);
-	struct drm_encoder *encoder = &dp->encoder;
-
-	if (!encoder->crtc)
-		return -EPERM;
-
-	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
-
-	return 0;
-}
-
-static int exynos_dp_poweron(struct analogix_dp_plat_data *plat_data)
+static void exynos_dp_mode_set(struct drm_encoder *encoder,
+			       struct drm_display_mode *mode,
+			       struct drm_display_mode *adjusted_mode)
 {
-	return exynos_dp_crtc_clock_enable(plat_data, true);
 }
 
-static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
+static void exynos_dp_crtc_clock_enable(struct drm_encoder *encoder,
+					bool enable)
 {
-	return exynos_dp_crtc_clock_enable(plat_data, false);
+	if (encoder->crtc)
+		exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
 }
 
-static void exynos_dp_mode_set(struct drm_encoder *encoder,
-			       struct drm_display_mode *mode,
-			       struct drm_display_mode *adjusted_mode)
+static void exynos_dp_enable(struct drm_encoder *encoder)
 {
+	exynos_dp_crtc_clock_enable(encoder, true);
 }
 
-static void exynos_dp_nop(struct drm_encoder *encoder)
+static void exynos_dp_disable(struct drm_encoder *encoder)
 {
-	/* do nothing */
+	exynos_dp_crtc_clock_enable(encoder, false);
 }
 
 static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
@@ -84,8 +72,8 @@ static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
 
 static const struct drm_encoder_helper_funcs exynos_dp_encoder_helper_funcs = {
 	.mode_set = exynos_dp_mode_set,
-	.enable = exynos_dp_nop,
-	.disable = exynos_dp_nop,
+	.enable = exynos_dp_enable,
+	.disable = exynos_dp_disable,
 };
 
 static int exynos_dp_bind(struct device *dev, struct device *master, void *data)
@@ -170,8 +158,6 @@ static int exynos_dp_probe(struct platform_device *pdev)
 
 	/* The remote port can be either a panel or a bridge */
 	dp->plat_data.dev_type = EXYNOS_DP;
-	dp->plat_data.power_on = exynos_dp_poweron;
-	dp->plat_data.power_off = exynos_dp_poweroff;
 	dp->plat_data.ops = &exynos_dp_ops;
 
 	dp->adp = analogix_dp_probe(dev, &dp->plat_data);

-- 
2.43.0


