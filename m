Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778445;
	b=qzY1UF5NvnP7c1XUUYgWCjR8ytND2J18qg/8k/vJVN6BdKSVjPje+qICR7+trWnVgRfC
	 oAnCjfM9QPL9FChHydXt+dCLXXfVXEwIbv59fT/lnBeiAfsy3eBOSZQb/HbvTNyi+rbe1
	 l82+x4CU1mGVC6w4Wjbf72v0UEF73e9evGiGGwiyzbyeqGoQ+QY28febFPbfFPl9NmKqs
	 fPzazHhXrGtMBMsTvBKyPSZcYjLT2Hv54yl9YQpedNj7mzxFXpT+SYVO5u2BjE1eSL49H
	 kSuPPoUFZpdpfj78xkflQH6aAbCg8St8Nm+zCXlSuXhDEsVeEMzMnoWLoylxKLLxvUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778445;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	b=p2pR7UbN5XlWimzqPxxnD1IJpEl6UTN3oI5X6/sT+9Ri/awG8Q0esCYAvv6eU4Yp7q+I
	 v607p2UE+7uUYLzSvXDBnjdyKgMHPn05Ur+KRY5x1LUq7P/NkPB5jVOzOJn+s8+sNlpaG
	 mnCN+HcOYevTAg8vdyIYHnJ9KWZlyomvsZjrFrjO8zh7bbd8T9J+vOnGxMdSOZNYW4pWX
	 Qq69GIjbt+0YmCRXTRskm13Wf//XUQ3x5QzxxhN7UbfI2bJG4fNH6iILDYLiCTKf2245f
	 Wh10+4PobE2WaW7xiwjcRyC3w2mQAlEmETYSAdlN3C7tWzt88utM7XqZqhpg1SESA4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZdIhBuG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A9C606A33E;
	Sun, 20 Dec 2026 14:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZdIhBuG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778445;
	b=DFvXerk8VJHoYPmUkcw4m4GVyySCxqUEeMcQakuGcA4Wrp8oyPeYx3BvMgDPxx/yoap3
	 4vnK74OCE0n1W8wvQQB4KJ6bS3WSXWnPf3o42ADFu6JoXg2xACgEhWARUVYCpyz+0ptxE
	 StfqdsoDV+mDW81zONP4OC4i0kqzTsPfyqJEUY718CjGAecWDFF/RtHGsobUwQpSAEtic
	 SGTDI1RjjvZXqrmCd9LT+et5SuSpy81JYuYw6MU7Cacx+uA+MKxub6h0yFL+MQFiyQf8c
	 RFGG7XG6fxaaQikH3mp5XrFgQFO3TYzqzFrEkdlN8vMMxwF+I7/0T7j9Wx0g3tuJE4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778445;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	b=nq4ACRQnTCeHsnuQGfvhWcTmUE4UywGBQ215xqNbGTTy5c/eWG9wi4mRlte2xCUXox4s
	 Cg2Sl9/EktU9NXscc3M9Y2PUKsP4OJpGaNmWZoG56xSdf7K66VHr82VrwRLQ9sPaWaPYL
	 82M/uvaS9IXlqLcpqqYzoIXKQf/kMRDOTqG0GgVMSufGW88nbkNks0gtmHiPW6q8zx9Gx
	 FOe7UqhkEgyETMVdgHhkGTdtYIORfJuBX8P05msCSTyO+mhW9J9etPnGwU+2rH0dCjjSB
	 t7xoOeEla+EeH4OKyAyVEXDmqGGXDpLS+pNwnjVYephACiuIXj2lpQ+p7zvcME03BdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 84C9D1F000DB;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778445;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CZdIhBuGT+O5unH2DpZbdBGTEMDfgcUNsyuBjdsdvRp7CwADd2bwcAwIe2cHV0i+r
	 SHsqIfGkiGDkrYlOKo1EMnUi7so9t3LddS65k4g7nKsSOYZffGv4MriYH6z+8PsCPS
	 Ss5O456GG20f10c1NLwbTi3JrXt2fo0bIWah01W8rBFQ2LM9uXu2cmeZEAqCV+kSuB
	 ldkQnZSM29iTdIe0JOoZi5T+0vv5OjPyxqnVBb8Mf0r1mLhcUxR6DmZVSFdxLozt7C
	 c0YyXO05tgCm3HcVNx9pYpxv9Yu02U1tzunxTLV4F8KKAE8Pzty0ujXydl0OagHU1K
	 fI0mrLOacx+tA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F69155CFA;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:03 +0000
Subject: [PATCH v2 2/3] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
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
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v2-2-391eae0b2f32@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
To: cw00.choi@samsung.com, krzk@kernel.org, sboyd@kernel.org, 
 s.nawrocki@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778441; l=1127;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2FtXNQG/gbPCcC+mctetdJWB+irNQ9dpmYYxFp7oyow=;
 b=Kr4UqQGZFuWiEb6jr1Zbmp8L9JZxSw6RKSwbqOonKwe+QGRuy0twX0cE5Ccd+olOjMacDMbak
 StndGtnP6B8C2wcZyhsyoc0SytXxV4GGvz0ZIO8aVPEqRHuylwfDkcH
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
clocks and the audio SRAM controller. LPASS needs the SRAM clock
alongside the existing audio DMA clock for reset. Keep all previously
published IDs unchanged.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..630c32c 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -125,6 +125,8 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
+#define PCLK_MCT			6
+/* Legacy count retained for source compatibility. */
 #define PERIS_NR_CLK			6
 
 /* FSYS0 */
@@ -200,5 +202,9 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
+/* Legacy count retained for source compatibility. */
 #define AUD_NR_CLK			6
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.56.1


