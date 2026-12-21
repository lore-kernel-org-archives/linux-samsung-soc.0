Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813293;
	b=XdowLsHMF6ClgHdvmju9Fa3zmZfTfXqq3976lFJLdj+JdkJ/ILwXA5tZuE04ccYv2bBK
	 Zbndm4QjoVOevKDeda3o9wmgI+4PaBAI9++ky1rf8+EKQ1aNzJJ88AcWWnboNUrUVcqYn
	 Ct8p5ANvTaSBEVFKtWriI28IrBKZEdc3XFZm/Eoj9VPY5FQPcU9+lGVCuakmgTNo8jX5J
	 byqjth8ov0V+MRzKVMRc88AlXQM5nO6kfh9Ajp0zpV5l1XqjTPWHnm7e+m4vZEz7Tzfff
	 zrDDoORLIe4VcEWtr0SwvpTGDxT7+WDc4/MKDKZ870xiBOpCLKenzwHTsFY0YoB9b4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813293;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vNJqRjK0f3zVHX/olCn0RDdf4B6eX3vX4SBP0afQTpM=;
	b=KbE2bo/3JnKjxFGVlsDTNbVkaZKYDY2mVG9DnYXhYMZTBQXJNO4hYu/I18CJe5A7byya
	 7kh+elq902xg0qskp/y8XPdgfueJnglmBC2y71U3TpWzSJraITUPKqKYgKbeF8zNrvibc
	 er+jpUutOA9hmXD8UmUIfFAWI9cU2/1LD4SI00Degj+G3QYCaoRj+GCdaarfk7qZ6KvfE
	 j8h3mrkXiX3N2gsGUvIxX7gORSzavLMGyxIfk/ZVxvJfLIHf0nh/tXrb8ygF/KQtT8HWh
	 LsHND/FTAeI738EkaHdDsOYcOHYBecfEB0+x4BknSrow8GtrB3Qovpts8D75L9LXwmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzqCJkrW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17D2606A338;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzqCJkrW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813293;
	b=ZUNaIYXFddLBcOCrT4pPZGsaMRVdI4gXUd4WsTYZvDTbWdiqfEMJ5mtdcLBNCFp4GRHu
	 NcITCRk3gZ37KxbOAOg410sFtqGHDCD/GjMD9BK7IhXFCTWtv7ljmcsNETx/vpPndbx9+
	 hGiNtH303hJ/v5B4nvfoCXQ+ExMUJrzNst4InTYLLMamPAkmkzEHDWBwZSDJg+SMtlJev
	 lz4khGykDDHBbApgDaFv4XTd4v25SBS0JTKDuYDdYoM0I0I9gXaUcHMOLFLDXFQ7vL24s
	 h4IWeQ7sHv8qy/WZAmp00r3blIhvZvRKDJdFbur19jxG5ecTxf2M84HpsLrcq6ryGDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vNJqRjK0f3zVHX/olCn0RDdf4B6eX3vX4SBP0afQTpM=;
	b=VVE8n6cMXSEWL7SgIvTc0PC14J9R+R+beYgQwHVWAHb2m5ss+DbEApW0j7GWsOGYWr1T
	 8zbO+9RHRH4BZ89+yIPO5sUOjW58GZH8bO+1j7lNjOhHyj6Jyu1Bo222R9QAqj8msaLkK
	 NGGZdh//9Zlt5xHgK2DYAvgfmMMzb+ZCLQwG5znTXrRadw+P4fL8D9cQD1uSVrOkQOoYQ
	 yG1s5T266KYfGmGq1FLujFQHAmMcuZ0HRAHIyQBYveNzYABhLjB8aalKSFFmOve0cIWFS
	 DxYLOCVWHcv0HxaB5dMiUb8RE+tZEXKht9Dstv9eFTQaGfpkegWHHF4m6t/vG6UDRTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B28C91F000DC;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813293;
	bh=vNJqRjK0f3zVHX/olCn0RDdf4B6eX3vX4SBP0afQTpM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CzqCJkrWib3j03/Pmq30T0HM2eDsLCY9eUkWXv+avphjKlpweKUHaP50ogJ0VvZC0
	 zYSB2pgpGwGY8NCiqDFyhdaV4+UIFIACvITSOGbMl57YNpZrCH2J1rYvm5RQl7TIl0
	 yUdIq00IXoPd1PO2cbhC7lcREuHpF1HnW0cRxFRvTOTg6Ayw6EQ5zJo1Fld2ZJRMH5
	 TLomhurHrWjoXqX/mtblr51gv6hIkK3KreT0b2JTYwH4jCI/t1QDP9ibsmaphf0eho
	 Q2Y1ZymhnM5c0y7uRhiBUP0UjvKiOwRJlbad+zfjF5rSzlnDoqGghLCJdKz+94j0bx
	 qJqLZAzFHxDyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EB4255E4A;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:34:51 +0000
Subject: [PATCH v3 2/4] clk: samsung: exynos7: Keep the PERIS bus clock
 enabled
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
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-2-b3c769a3b702@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=1669;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=vt2R4xmK+HcYF8dEEyvaGbHtn8cMZ7IbLXzhsje/usA=;
 b=NJfFJRqn7ndKq5RcT2IWis76RLgYsxPrUXRNg1UnvoRpF035hDUc3p42YInN51NhfM93MBGZF
 srMF9ngpji0DvU5yvRPLkP4UvDawcxLE4/TbLC7KlCcjuU7MitWx7qI
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The TOPC gate feeding the PERIS user mux can be disabled when the
last peripheral clock is released. If the mux selects this input,
subsequent accesses to the CMU registers can hang. The gate can
also be disabled during unused clock cleanup.

Mark aclk_peris_66 critical and save its enable register across
suspend. This also protects boards using the original PERIS clocks
without any MCT consumer.

Fixes: 2cbb51574557 ("clk: samsung: exynos7: Adds missing clocks gates of CMU_TOPC")
Fixes: 6ce0f5cf11a1 ("clk: samsung: exynos7: Correct CMU_PERIS clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index c3fd207..a9108ec 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -82,6 +82,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	DIV_TOPC0,
 	DIV_TOPC1,
 	DIV_TOPC3,
+	ENABLE_ACLK_TOPC1,
 };
 
 static const struct samsung_mux_clock topc_mux_clks[] __initconst = {
@@ -146,8 +147,9 @@ static const struct samsung_gate_clock topc_gate_clks[] __initconst = {
 	GATE(ACLK_MSCL_532, "aclk_mscl_532", "dout_aclk_mscl_532",
 		ENABLE_ACLK_TOPC1, 20, 0, 0),
 
+	/* Keep the PERIS register bus accessible after the last user. */
 	GATE(ACLK_PERIS_66, "aclk_peris_66", "dout_aclk_peris_66",
-		ENABLE_ACLK_TOPC1, 24, 0, 0),
+		ENABLE_ACLK_TOPC1, 24, CLK_IS_CRITICAL, 0),
 
 	GATE(SCLK_AUD_PLL, "sclk_aud_pll", "dout_sclk_aud_pll",
 		ENABLE_SCLK_TOPC1, 20, 0, 0),

-- 
2.56.1


