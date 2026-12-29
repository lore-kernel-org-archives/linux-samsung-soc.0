Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575833;
	b=W4jYcyk6ISwspOS2F7Kxh6jkJS/dK5emhFg/Aw5M63T1SXD/toSLftKlsIYV0dJ66ukj
	 nka0moLHT4D8NhKa/G5NkqfRqlxlKK0AIEYJLc4e0zY2A9qhK6l3NU+x7iYo50BCPjdtt
	 vqUWprMURDAJ3fwOlrnJVn/tSOwCVIeo23wPtv4C17EpojHryPPeeA4d57PFhf4h4DOZQ
	 +9co0dMBULMauf7TQoU69dU4ZQ1qvy4R7QVS/QUc3o10ODiaot0/AQASvsmdqvPweMFME
	 vblhI5qPSqoJmg+5//gQZFvvDi6dnGkrUzxHzeaqDCpD8YpDmoa3fONGacDWHh5FP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
	b=Beb7EQh/jQ+m/sZVIMS9j2hIc8UrYdpn2BasPNimxom8HIU035iVmM3+7HoadO5NCo0y
	 f8AecHWJEopyDZ0Cz+ymT5Nj3CRr2Z8/jXTgCb5E11WjXu2RU6dKS8KcFUZ1ckdBftGp5
	 ZC3gryz660OJbL9yGqMRmq8LGP3qWHYGouBH1pme7WsZ8CVScYP4VlNi/kdMuCOQi7vUJ
	 Z+bLXMbxrahwZ+jLxR+LnIcLou9fEMh41wUajEj2BXQ+NCV5i9TV0Zy/LhnyH0mD+pH7I
	 qNylRPEb+cdxtHNr0jdwpNBz3aSce/qdbEGLlSzPSU6Hs3rkTLxO2vfWCcJQlXtaZPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AF760A2600
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AF760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5607159eb85so79692251cf.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575831; x=1799180631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=oONr4uQqfYZVy4d7GR5gGfT78NmeLxDyKhkvEeNSHyzrdffmdMra/TFdH9r/G7hrNI
         hmby7HnVIwGSlLEKVp6AntTjn14IiK+Spf7TFWmJBQhKE9J+HDh7dR/TBIngIQ6NrIPJ
         vyhkcGFwwl5jzuc+p4NL/lDziolpTjJH+/jPnI/BB3HFDVmxiVa16bsBHM5i6E08LxFb
         Ox6SigKXMsWlv/mWKJHetssRWgvXQf4R0wR+zvbwj2q+ekm/HUvygaMZaid+7+1SMTI9
         +5WWDuaeF0O6v7XPBfOq/ulFXQcGFUTfJ5sJBgHveo5DvvpuzxD3UxNbuNVWFcSCAybB
         I6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575831; x=1799180631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=fj6QKTwlsqvZvaLnEqeknODV2k4+sLljQcz+hpEwQJl6Q9MCi8DxPZIUrTi8YDU3js
         3jCUmzrcEoxYioiJbl+O2rBxMZoi2ebghtDc5NhyzsAFkUdAGNKj8Fqg9ioM9EIt6l1Z
         m8adI/NPuQUxe4T+zbiwiJriDA4Ih4icaQ5Ol43brtf6jPhn87YU4u1M8alz5Xw+Qpnn
         rBtTcplNU/Xev5G7rVoghePGahlMOiNJ4iA97VCs4dcNvIB7/cSMf4zIv1Hwn3JPvJga
         fTIPrgHEIaIjze+C0EzQn5woaTVNKy4eaZhV7jJB3aPw//GvROjk8I5oNRLQlY0Bs+9t
         vlJA==
X-Forwarded-Encrypted: i=1; AL+hErH2g8woaDtok7RJQu4UxDZ1mudm0flze/apawKzSw5OHdWWS4HwBy8m4jrqd7Lq52/cm9+gPlPlpBzfVzLH8CbLGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkPSQYdsIUDhMAfFekoqIpKXVubvQesNfHBC3/zz465jD5PkNW
	X8WwktCdXyFf6z7fACnVtCYZ867x6CZAG0pPrQLj43CJyvEwtXGlLWUL
X-Gm-Gg: AZFdTZciznFkOm6ALp5yZziezyJNU6GjyYDP+ukjrrJ0DKv7zsBeEKNGdr0/uHCgrgV
	hkUs8ot7SkCEWQAe19GF41UtXA3GzaVif73IraaDw4XTrlLRtZJD/uhvUTNPt6V9DIKqiQLJ6Bm
	kiywc6aqFcCu+TzCwPgfrvawnC5davVsSSKi9aXUIXXk0fG5zp6Zz/48NRSOw5qSZWYMDml5Py5
	LbdRaMwEaWDIfeCyFv+jNHiHHGWon0QUhBsD6tRU1es+vt0+sejAQudKa2OSxHtWXrpw5bf5TSO
	VKNu4kDx+OxtalrL0pi1ovYt4cIf00ilDeWDWjT5bMAqB/hanVQ5EO/5yUCFr/Pj9TEjsKghdFO
	KvgNPdq5smFCsJ2AG4B+YKoK+kFQonu3SObpmObUZWpp7/DQwzTGDwhizWgpK98MuvnRaInkln+
	+EPo64N/yyFSo/os6uCWoK45Gjn/6j1bnM1zr+1DifY2n24u0oWt3xRhmZVteve8mxmMwbMWm06
	2nJg4CsucNZ3BdlurucKxN/4dl+OZ+wOxOtpDPTsFiuItbeBQ2XzG8uXetSJBVf3MzMcq4//Bpr
	K6bsg1oPrM8afK8gspPdPT7N7B2KZypLe8UvuX8PafFeuOoeeXrc0tveRCYdZmuJzgL4KaDcxLF
	I4XitT23h7zWFpoenXl2AZ+tYdagPBOIe/S8MV2EKxeacBPu8Z5ShT+4OtztL
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr417237281cf.23.1798575831041;
        Tue, 29 Dec 2026 12:23:51 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 10/12] watchdog: s3c2410_wdt: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:53 -0500
Message-ID: <20261229201955.731569-11-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

The watchdogs of Google Tensor G3 (GS301) and Google Tensor G4 (GS401) are
like the ones of gs101, but CLUSTER1_NONCPU_OUT is at 0x1520 instead of
0x1420 and CLUSTER1_NONCPU_INT_EN is at 0x1544 instead of 0x1444. Bit 4 in
the OUT register of each cluster enables the counter of that cluster.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/watchdog/s3c2410_wdt.c | 37 +++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index 7053963fb0ac..10221b469ec3 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -85,6 +85,10 @@
 #define GS_CLUSTER2_NONCPU_INT_EN		0x1644
 #define GS_RST_STAT_REG_OFFSET			0x3B44
 
+#define GS301_CLUSTER1_NONCPU_OUT		0x1520
+#define GS301_CLUSTER1_NONCPU_INT_EN		0x1544
+#define GS301_CLUSTER_CNT_EN_BIT			4
+
 #define EXYNOS990_CLUSTER2_NONCPU_OUT		0x1620
 #define EXYNOS990_CLUSTER2_NONCPU_INT_EN	0x1644
 #define EXYNOS990_CLUSTER2_WDTRESET_BIT		23
@@ -359,6 +363,32 @@ static const struct s3c2410_wdt_variant drv_data_gs101_cl1 = {
 		  QUIRK_HAS_DBGACK_BIT,
 };
 
+static const struct s3c2410_wdt_variant drv_data_gs301_cl0 = {
+	.mask_reset_reg = GS_CLUSTER0_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 0,
+	.cnt_en_reg = GS_CLUSTER0_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
+static const struct s3c2410_wdt_variant drv_data_gs301_cl1 = {
+	.mask_reset_reg = GS301_CLUSTER1_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 1,
+	.cnt_en_reg = GS301_CLUSTER1_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl0 = {
 	.mask_reset_reg = EXYNOSAUTOV920_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -388,6 +418,8 @@ static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl1 = {
 static const struct of_device_id s3c2410_wdt_match[] = {
 	{ .compatible = "google,gs101-wdt",
 	  .data = &drv_data_gs101_cl0 },
+	{ .compatible = "google,gs301-wdt",
+	  .data = &drv_data_gs301_cl0 },
 	{ .compatible = "samsung,s3c6410-wdt",
 	  .data = &drv_data_s3c6410 },
 	{ .compatible = "samsung,exynos5250-wdt",
@@ -720,10 +752,11 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 			   platform_get_device_id(pdev)->driver_data;
 	}
 
-	/* Choose Exynos850/ExynosAutov9 driver data w.r.t. cluster index */
+	/* Choose the driver data by the cluster index */
 	if (variant == &drv_data_exynos850_cl0 ||
 	    variant == &drv_data_exynosautov9_cl0 ||
 	    variant == &drv_data_gs101_cl0 ||
+	    variant == &drv_data_gs301_cl0 ||
 	    variant == &drv_data_exynosautov920_cl0 ||
 	    variant == &drv_data_exynos990_cl0) {
 		u32 index;
@@ -744,6 +777,8 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 				variant = &drv_data_exynosautov9_cl1;
 			else if (variant == &drv_data_gs101_cl0)
 				variant = &drv_data_gs101_cl1;
+			else if (variant == &drv_data_gs301_cl0)
+				variant = &drv_data_gs301_cl1;
 			else if (variant == &drv_data_exynosautov920_cl0)
 				variant = &drv_data_exynosautov920_cl1;
 			break;
-- 
2.98.0

