Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319468;
	b=O4VzG8oPX1w49rWY3gYb+1dSSyQ2KIn+p36+dSbN3uW6Ms6RXPeFGBhZR9BtAYy190zw
	 WTm5siPy9QiEpeDU8a3jsF3g5med3BEw9ng+P1pZ+7R2ipqVIPfWDWJbI0zsNMGAT5yOh
	 THpzWLddHMj6DzaaQhP3hk9fmdo+YSIs5obvD0O2td6o3/E7DymATdl9HPg2zmWTdVFh9
	 PByrJT/avtJtHTPFdlMh93bOWdYQ5L3RyL5EATAVhgO8TW7n6tgpxwNVLjJUZqCIsNvVD
	 25R0fkJghSgu3c1zJ0sRqqlEdVbh9l0DlFugm0Sf1viQarwkpXuAmPsNn/19GeWNCzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
	b=2bpy57X0HPAPKNmTETojar6K+OrjdUso/skQ8K0DKk85UbPyGpj2UxjPch0eDeubOmId
	 +jMtlzx38GN5kMJYSjxeslZCnQ8HOC2JcF5yNkx/zupJPp8yF/1CUlWIgMm1OplvH5bKb
	 AsITD+4Fwz/oRsfbSLSExkN5/UgK1LBCz8+2L7FoIOxBBHSVaKWDpUg4PcWzy+RFYE9K/
	 5CsbrXYCG2678RaBwO7wcP9FWtgP2WFP0pU0h+B7SFTLMfFG9VjG1TWDp/XVECQ+q/Ylm
	 FJoBVFrGJsXBL2m6wUQvZNQYs8Ui4FfKahvuLVNs4CR0oQa5fNy20fZGqxxJCxt9+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=E9y8oklP;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AE8606A321
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AE8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=E9y8oklP
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso190442a12.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 23:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319467; x=1797924267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
        b=E9y8oklPYwmMKaPIBBMtXm6rpOftjGkh/gmvfYGoCBtGa8rwe9AYrMbH4Dq0aZHoM/
         ztkRYgJxVia7I/kG3Gegiq07F65wuDWpoHhAUp4nHfZwHseUeyysm4IqGkyWGO9C31uE
         MUcIJWjtP1BZc4bMMjqcpMf3OKwhF1CdG+yt0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319467; x=1797924267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
        b=unRbbqEkqUJiJxh8wvrDkRFYkRyXXhUoh9oCE0vy1x9rhpnALUOPriWf3phpLjeO/u
         wBIsohhkIjCCLj6ZU0pqAOuPAMkyEPLMxUW8d+IlugogoNBf05MBqVF1SzmezCwRHNWF
         yp9L5qctFvWOCcy+11n8oOOWxnKZO8JyrADcqa7JuGxAldjOWG19+7ouoG3cR0nPFIGu
         XuWecPIvDLT5rkvbvHv5iCLyA4qsZ9bzTB8ErTE5tIfGSLAJG+std6rVnSA4Bzu4T3A2
         XmS1nwN5YP0hbYDZ7mcp3hK/hMgaUTI/DiTrBhUG5wDzOb9i6RFUb2K9iq6fPrGk8M+H
         tldQ==
X-Forwarded-Encrypted: i=1; AL+hErGD0B2QJ887UnFlwq8jU1nV6yfL5FrHqADaGItQB1g/c6ouYdQvkq54WoiU5dAj5CgyWIdEu5EImmbcq44SUBNDfw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+okxw7wruIqtLQncojm22pRmT0G8+uF1J9d4HW5l/1BkobrDHw
	d57YkA/2Bx/cLFNMrFchBgcuti5Xy1dQnSyp8dZpReTtvH3pb9Ud1jYx9uKCaEnjQQ==
X-Gm-Gg: AZFdTZeBB/hdId0lWTx+BKcZtjnEwRnKItssVG1Ar93bwGfLtfIRBx8zdo5BKkBV5Xd
	aqMRyEF/ncHx6ySDRZ8GRHUiHAEZxIjCi9fcyZwRAN3A90M2fLiiRujNQiHfPGK7KniMLlg5DaQ
	yHjy/HdFuMxorc2tYB4XUwM0hZjSEPjqhTaIEqfuCRRQFKrcb6gWskngOPNBacMXme4XNyOvhRW
	CfYdnTr63s7u91J0fLqHqdO02sqLT2UrwEDPZ81R/L3EoYgIocX0tC0LBeQjb+/faa+YJLfkEd9
	01mN87Xzs5vu99lkkZhVC8NJa6V1oyOPgaSxb7r2yd9eyrnt5BdKN6nf3oOVBunzU7AzHNOleHh
	ekWTzgo/8QZvNf1bUihcenHJ9RaJMAR7Zp+QYdDD3zldmn6IEctXc1NxIqtrulYhAkIL8rtgrl4
	Ua2cLySR7pCV6TQpIkf2dgFFX9zsJy3d+x9+Vj42zaL9lUhlhmhcn1YUek0n9cUOtsX9r2eFhOu
	EdTCAl+ouxan7MTeVt810IMcQcjDAx3kNBji9Sn8NUdsIS8bsNkvKosdINoufu3And9N8niy0tg
	DKdRv0z1k7XvUcPD9lHeL2fLO6lcqykZ/63pBGMJOIG4RkDYI5fj4X3sbx7bo/yDgIqyN7VOaZv
	bMGxItA==
X-Received: by 2002:a05:6a20:258b:b0:3e8:b7fd:628f with SMTP id adf61e73a8af0-42340c29fe3mr9077797637.22.1797319467332;
        Mon, 14 Dec 2026 23:24:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3c8487effsm778196a12.29.2026.12.14.23.24.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:26 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
Date: Tue, 15 Dec 2026 15:24:12 +0800
Message-ID: <20261215072415.2975393-2-wenst@chromium.org>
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

hdmi_mode_fixup() currently scans all connectors looking for one whose
legacy connector->encoder matches the HDMI encoder, and runs on every
atomic commit that includes the connector.

This causes two issues under atomic modesetting:
- On an initial enable from a disabled CRTC, legacy connector->encoder
  is still NULL during atomic check, so hdmi_mode_fixup() skips mode
  adjustment on the first modeset.
- drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
  ->mode_fixup() even when neither mode_changed nor connectors_changed
  is set. On a subsequent non-modeset commit that includes the
  connector, connector->encoder now matches and hdmi_mode_fixup() can
  silently replace crtc_state->adjusted_mode with a fallback mode from
  connector->modes without triggering a modeset, leaving hardware state
  (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
  skipping drm_atomic_add_affected_planes().

Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
directly instead of scanning legacy connector->encoder pointers, and
return early when neither mode_changed nor connectors_changed is set so
adjusted_mode is only modified during actual modesets. Also call
drm_mode_set_crtcinfo() after copying a fallback mode into
adjusted_mode.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config helper")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
 1 file changed, 14 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index ad36446c6bbb..a961bf3718e3 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder *encoder)
 	return ret;
 }
 
-static bool hdmi_mode_fixup(struct drm_encoder *encoder,
-			    const struct drm_display_mode *mode,
-			    struct drm_display_mode *adjusted_mode)
+static int hdmi_atomic_check(struct drm_encoder *encoder,
+			     struct drm_crtc_state *crtc_state,
+			     struct drm_connector_state *conn_state)
 {
-	struct drm_device *dev = encoder->dev;
-	struct drm_connector *connector;
+	struct hdmi_context *hdata = encoder_to_hdmi(encoder);
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct drm_connector *connector = &hdata->connector;
 	struct drm_display_mode *m;
-	struct drm_connector_list_iter conn_iter;
 	int mode_ok;
 
-	drm_mode_set_crtcinfo(adjusted_mode, 0);
-
-	drm_connector_list_iter_begin(dev, &conn_iter);
-	drm_for_each_connector_iter(connector, &conn_iter) {
-		if (connector->encoder == encoder)
-			break;
-	}
-	if (connector)
-		drm_connector_get(connector);
-	drm_connector_list_iter_end(&conn_iter);
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
 
-	if (!connector)
-		return true;
+	drm_mode_set_crtcinfo(adjusted_mode, 0);
 
 	mode_ok = hdmi_mode_valid(connector, adjusted_mode);
-
 	if (mode_ok == MODE_OK)
-		goto cleanup;
+		return 0;
 
 	/*
 	 * Find the most suitable mode and copy it to adjusted_mode.
@@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *encoder,
 			DRM_INFO("desired mode doesn't exist so\n");
 			DRM_INFO("use the most suitable mode among modes.\n");
 
-			DRM_DEV_DEBUG_KMS(dev->dev,
+			DRM_DEV_DEBUG_KMS(hdata->dev,
 					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
 					  m->hdisplay, m->vdisplay,
 					  drm_mode_vrefresh(m));
 
 			drm_mode_copy(adjusted_mode, m);
+			drm_mode_set_crtcinfo(adjusted_mode, 0);
 			break;
 		}
 	}
 
-cleanup:
-	drm_connector_put(connector);
-
-	return true;
+	return 0;
 }
 
 static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
@@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_funcs = {
-	.mode_fixup	= hdmi_mode_fixup,
+	.atomic_check	= hdmi_atomic_check,
 	.enable		= hdmi_enable,
 	.disable	= hdmi_disable,
 };
-- 
2.56.1.987.g2ec0ab4260-goog

