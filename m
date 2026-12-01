Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099651;
	b=WIlahpQSa8u/Z7l3dRCXVFyx5UI2YCyEt/cw/xwmfRbeAavyFs2JNEx02naJu98SPZ2g
	 YbFcF5dWZbv20hkv0/0aJ3mBQX4D1Gj3uDM0z4179vi5KFDS3/39J51rUR3ilCD36GFMA
	 C9dotVyI0pLQmfKcgwmn5r984pbEhypHANVqTHCdwLXO0vV7+SUWC4ogbXjtUdg9oP4ml
	 z5IaJDXzseSCEoDInH5N70RU0mk9GRqILlkF8iynKK89SrGKT6SkdG8w0NeWGRB95yNTn
	 6YAdQOKXUFbahRW40wXihXWSMP3Jb9NrLk1cv843D0XBHxWHfL4aLKcQEIluGmIUvBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
	b=bijK24Ra0rhds83nKaPQiyfJJDPquUD6hcUwneqPJjLoTfs7dIAts8pPJsaZ9D0laDJj
	 ovUZBu3pBMJ+5v6RqJQA7MC826o7BSc+KmyJN+2Xnr+bakx2/NHv/vEW7sRkLQ7K1S0K9
	 d4BSbY9A3ZPNIJHdyfSvbcsAVJDgHaT5jFluQKP/iBDyksRZQ8rsrhRFFcoDF481yAacW
	 q07nJEVrwutyfwv4/H5i8iFNE/sE6nqVCZSXdrxI4Pnk5TmIPRL1H3f4kTTqcStmsk+Jc
	 co6SSbp5Je6pR4lIsq/y8F3L6g8mK+mJ6pk486BkWWKgS1wYT3koXzndVESUMlFFgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCG1RCLJ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B267C606A325
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 04:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B267C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCG1RCLJ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f11330e550so21225085ad.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 20:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099650; x=1796704450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
        b=wCG1RCLJGlXgBxxooGEQRtaM3iq+i59EJt/rjpv7EFj1fAzn8n+64koAhdTGgyLBWS
         Bl2ixwQFTW4zHzjET2iwSLGkZnbsSSG26kOadR0qitaqsRG8g1DKMsPHVg4XivbNxI5+
         KfPGbF3ovok+kxr27oHuE9Fzx16b+BZGibljNLk8YosvhxpgFebX4vSq8MKtv1gcQW1Z
         3K3I6SZfuwKT5liWZpK7cTMb2McS1hd8uRfu2km6xEUGRblTpnbpJJgxrePJVvSa8ecp
         xCq7t5Gd20eTBSeoZiDn7a+key6Z0uWmM0q9KM3E5cG97GzHn5pkCb/hiJcNjHyaD/mI
         sKVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099650; x=1796704450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
        b=qs4fvSz6SDD1EoY0NsfyEVeMizAcBaIBp/wuoHdC4PUG7lrrplXUQn45brABBvUzRA
         oSAg7otLDpWumaWR/w6L/P90Vx0KHXYNSz7Arw1x+VdhcGklwxr189Ej8b251ujZlrku
         kMLJiIpJLqjI0BceGxvVFaeXBIrbqUQSWciH68/pq1wRae903ri19b9ayTD0mhOpV49D
         rWhyndlk2B+YGJI+cjBEFyudaXOcqxcEOzGdUv4M6aQu2ZdMJVNHVCxkCIQ4NuM7f5Pp
         UDylU9kNAvzygwWHWH1f/Av1PiZH2l9lsoXr3aUVzWRBjQhoxMjwDbQPtpNScG0KwkZw
         3v9w==
X-Forwarded-Encrypted: i=1; AL+hErG0mkQKs76G4IVcpBpFJr7L72olSI8MeaqMffJe5BLoxjIx3vATuGqXz/6F8fx3Ya7w0zN69eydpCQ8LPK9ozEWUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+YWYUOr/XPQQKsFNK12mrk6Bf8obqtf01lPtfDKyP0LipdaOZI
	PPPvzdmcdsUaLe/Sj543nvVSOjpBGjcuJjIAGUAMY9y1FAd1SItm+6px
X-Gm-Gg: AZFdTZevje23Boa36di/VEqRfsZsDt9iO90eVhXw2g/bte/QkTDN6S3qotk3B++pDAI
	3wsoT0HE/U21dmZTh2WROhd6mKq+aJ05G+pYNJnpyYfpU5zbSdADoP1KeE7N5FOgtsF5Y9TTsWn
	NDz5Dlun/mR7peIt0z3qH6U9VxPkMGvuVgUo7ETJ3XisCo+rv9rmTkAy/Jvdn0xe30LdZi3Y+D8
	n1AYkehBcfibIDmwaYy/Rb0pRdVM1DrGKBcTfaapjaW+dSD1H2BmqO8qnSYltbhGGr5Y1eORf4E
	XQq6QsStONQH2c0r/xQla+fakz+sm6eQkvFy2EQ11ZvCx9z+IezuDZdsYgn92S7L8cAb8MwexwI
	rWjBRX25tBOMVWvNJwBndPEHqhZJsCqMLlvn79p/BhxolVFroy+6sCYQ+Jfee709+s1CMLBYi2L
	aR1Umz5G5dkDL8G2lSjHNUp4sCYEloEg98AO/0wegSGxryxVIcGuXd0wEXTMc7BHq8mCPwOWptV
	ws5Ch0EIxsb38OLXgItGqzHFG4x/qhKPz4birR4nuLZnsHSJoxBMLtzNuWWkxraxDusUHoQ0CaU
	wK0apgwAe/YCAG6sGtsP0Te0cQLbSd6vGAwVfHoedVjVGix0onhmvU1amBTukvZlDcgNr6VxuCi
	AgH4hufaPmQCNd2SkX+as7SCbBhg2OowwqhUx4vY3UU2i6zkJqn34L58GPJdnqvM=
X-Received: by 2002:a17:903:32ce:b0:2e9:7ff5:5459 with SMTP id d9443c01a7336-2f03f17d17amr405275745ad.15.1796099650086;
        Mon, 30 Nov 2026 20:34:10 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm180000515ad.1.2026.11.30.20.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:34:09 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	dianders@chromium.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	hoegeun.kwon@samsung.com,
	human.hwang@samsung.com,
	dh09.lee@samsung.com,
	treding@nvidia.com,
	andrzej.hajda@intel.com,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
Date: Tue,  1 Dec 2026 12:33:56 +0800
Message-ID: <20261201043357.2064027-2-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201043357.2064027-1-hungen3108@gmail.com>
References: <20261201043357.2064027-1-hungen3108@gmail.com>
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

If s6e3ha2_disable() returns an error from mipi_dsi_dcs_enter_sleep_mode()
or mipi_dsi_dcs_set_display_off(), drm_panel_disable() skips clearing
panel->enabled and s6e3ha2_disable() also skips updating
bl_dev->props.power. unprepare() still powers the panel off, but the next
drm_panel_enable() sees the panel as already enabled and does nothing,
leaving the panel dark.

Log any DCS command failure, continue with the remaining disable sequence,
and always return 0 from s6e3ha2_disable().

Fixes: ed29f9426d9b ("drm/panel: Add support for S6E3HA2 panel driver on TM2 board")
Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c b/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
index cede897ff69d..3a90b83002e5 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
@@ -504,8 +504,13 @@ static int s6e3ha2_disable(struct drm_panel *panel)
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
 	int ret;
 
-	s6e3ha2_call_write_func(ret, mipi_dsi_dcs_enter_sleep_mode(dsi));
-	s6e3ha2_call_write_func(ret, mipi_dsi_dcs_set_display_off(dsi));
+	ret = mipi_dsi_dcs_enter_sleep_mode(dsi);
+	if (ret < 0)
+		dev_err(ctx->dev, "failed to enter sleep mode: %d\n", ret);
+
+	ret = mipi_dsi_dcs_set_display_off(dsi);
+	if (ret < 0)
+		dev_err(ctx->dev, "failed to set display off: %d\n", ret);
 
 	msleep(40);
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_REDUCED;
-- 
2.43.0

