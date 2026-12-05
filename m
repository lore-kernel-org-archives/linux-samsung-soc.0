Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796514289;
	b=SFH3N0BjMgQVohcWfQFIwwkWOBVtGx5LeFwrMhBK8WGjBaP1U9wOhVwt2DAsUuiMp5dZ
	 YoZrB98MDr2nmxudNZfHsHffgkKkk+FsjyHxFYjhPqnz+O/ouxRRpX97oUIDIAu6QUEy4
	 glGB7H0mhY4Mpo5pdwv1eSfwVChXydW8MNyhYZozk7xcNjk+yr6A/z7+YqQ1OfYtLsGOc
	 kHZfU2yvsfrMER5a6AD7CDXoHIBSzp6sKlhbOUSF4ej1vL2M47vyKI754+5MpouS9CoLU
	 kqVuyyG1GbyWP/kxHTaQEAUZpofSHpFWabvdhC2Lf8/Jm/MCI/h44fn+MUvSJNGklMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514289;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=npHzybl4zGWi+dIOLCvnxztDc8XShQWyBWV4E+RCli4=;
	b=u4ny7ewLCkutTFHoxhNJQFWPsOAUgz35+6eLm/+6QjJV3EKPFe0rO0g38LB975/MCvia
	 Dz8MdvWAeJeJxT+2HdPjsvKAaVlvxGiEwu+h/WCSoMqkvnmQbt72S9/kmn9IDNh2PIH7M
	 p07jA7/5lKP1Q1amtJ6LYiVr0E1bufikSf7vc7WZ9zTPN6ORF9fTMyHo7yyZ/QWwyb0QJ
	 pSmGbpKm7KI9RwqOw1ciVGfIUalR3BUieXpGN1hB7yETwk7PMe9D1YkSHNDwe5aXgsgic
	 oRd4NA+0m6uNoU53X3N2IQN3jzeNSamixebK/1Sa+nieALxDqGmHUttj88GtKflJIxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wtg2vAtZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A47E606A685;
	Sat,  5 Dec 2026 23:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wtg2vAtZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796514288;
	b=w75YQzNzECy/04VO5boifsr2Hvjqxib3yo5QzBBqvVcF8owzkPCEZBclffJhBNH/NzGa
	 8aaDzjdxAS64IqACL+Y9tg3FIkk8ZdM0FdJ6SSFdYd4g9onYGuwNfTNcRrhIc0Oqh32pn
	 fnOerZSakZ7f2/ftPHOzcVGmrarxHZlRR/3ol/52IUVpUTpYfJfBSPLoa5xI+j06p+vc6
	 Inb8vZLdafe/Gspdf62XKcXpOJPuh+9nSq8bOdhiWNjAzJQiXQb/+obiHVQM5ad927HQI
	 bwUENFC+IoYWy07RuubGayJ5Rn9+jRjUuuYNzt/hDtTuM4dau5zgf9Q1uu5lS2G85qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796514288;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=npHzybl4zGWi+dIOLCvnxztDc8XShQWyBWV4E+RCli4=;
	b=FflHRQ1s3zCKC9wwp1D7QPz9DQukvdVrpNi/DDRaoLxUkdHZIVEKxfQrXWFUKXNKqo9q
	 vUZ0RWCdVRws/RfuaLC9E+m5tz0J3/2F8bA263pVAen9jqnKR6HYg/zNai1trKuV2/MbV
	 BtAbJYhQgOkvI+R2KI0BxOE06xIA6jWtWLiudsyUR0NWNK/jPzqsCzCx3yJCQX2ZN855i
	 nFztXXevaVWS380M+/9S5EBHeKhmi1/e8YyZQPKDxcFeYYz9qZRzpfTUjKLlYAy8nhjcJ
	 HcEMrWiYLp2E4ktMd8aGpz4bFw7qMwuPOnF8cf2eBj48nh+x78IvuLjYFJXiuH2cAhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B00481F00A13;
	Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514288;
	bh=npHzybl4zGWi+dIOLCvnxztDc8XShQWyBWV4E+RCli4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wtg2vAtZLP4gKv+z0W3Sa+6XwFzb3tfTz9K9moP1ImQf/FU01bW6i0+58gr464m8f
	 gL4B1YXgJLK0zE/SO4uVQg+DNYrpdhi/liZM/lSr0t3k7Kv9GaQEPk18xnGY7VZAY0
	 4iLPdgN1n2RgwhnFLFfdR0wUEjW2aTFsTnwGvXMB85YqrqZ54xdIROgzfXkhp9TRP5
	 7HQ/L7ZjmOZobym60jwcYJsrfyuCZQSKgH8H8JKs1q7mLokXbnbB/z9CzUBFkv+fSy
	 RITBqe4RmWS86Rg3JZZgErAIMbVinP2UH3klQizdRwzr8bgVJFoidhLnMMmE08gTq0
	 9e5zkdKqNCrcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37DC450511;
	Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
From: Alexandre Marquet via B4 Relay <devnull+tb.a-marquet.fr@kernel.org>
Date: Sun, 06 Dec 2026 00:44:28 +0100
Subject: [PATCH v2 4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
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
Message-Id: <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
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
 Alexandre Marquet <tb@a-marquet.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796514285; l=2092;
 i=tb@a-marquet.fr; s=20261023; h=from:subject:message-id;
 bh=nbzd+h+D38+/Ukqu1E04TLGxH4FDZlpz3jf35F2/KIY=;
 b=YviGzJNa3TZOrBm3zUaS+XdmUyE7XDVeZdI7W81ESU1lbdp+swoKnNrOKdUXjtC/5mU6B1umd
 /WKapv0lYOFAe9Q5PBhm0gUi6oDSLwaAwUjeVGv+hUTsnlr4OQlkec5
X-Developer-Key: i=tb@a-marquet.fr; a=ed25519;
 pk=zVRSO6FDK46rqmeA2GuzAhM24eFlUq1QpmXi9/KCFyk=
X-Endpoint-Received: by B4 Relay for tb@a-marquet.fr/20261023 with
 auth_id=1334
X-Original-From: Alexandre Marquet <tb@a-marquet.fr>
Reply-To: tb@a-marquet.fr
Content-Transfer-Encoding: 7bit

From: Alexandre Marquet <tb@a-marquet.fr>

Add an entry for the eDP SEC LTL101DL02-002 panel used in
google-manta.

Delays were matched from the code of the downstream kernel that shipped
with the device, which waits:
 - at least 500ms before toggling the power-on GPIO: matched to
   .unprepare.
 - 200ms after toggling the power-on GPIO: matched to .hpd_absent.
 - 97ms before toggling the backlight power-on GPIO: matched to .enable.

Raw EDID dump:

00 ff ff ff ff ff ff 00 4c a3 0f 9c 00 00 00 00
05 0e 01 03 80 21 19 78 0a 87 fe 98 57 51 8c 27
21 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 14 69 00 a0 a0 40 2e 60 30 20
36 00 1e d6 10 00 00 19 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 9e

Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
---
 drivers/gpu/drm/panel/panel-edp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 9aab41dbc304e..66bef06f2c5e3 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -1850,6 +1850,12 @@ static const struct panel_delay delay_200_500_e80_pu100 = {
 	.pre_unprepare = 100,
 };
 
+static const struct panel_delay delay_200_500_e97 = {
+	.hpd_absent = 200,
+	.unprepare = 500,
+	.enable = 97,
+};
+
 static const struct panel_delay delay_200_500_e200 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
@@ -2185,6 +2191,8 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('L', 'G', 'D', 0x0779, &delay_200_500_e200_d200, "LP129WT332166"),
 	EDP_PANEL_ENTRY('L', 'G', 'D', 0x07fe, &delay_200_500_e200_d200, "LP116WHA-SPB1"),
 
+	EDP_PANEL_ENTRY('S', 'E', 'C', 0x9c0f, &delay_200_500_e97, "LTL101DL02-002"),
+
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x1511, &delay_200_500_e50, "LQ140M1JW48"),
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x1523, &delay_80_500_e50, "LQ140M1JW46"),
 	EDP_PANEL_ENTRY('S', 'H', 'P', 0x153a, &delay_200_500_e50, "LQ140T1JH01"),

-- 
2.43.0


