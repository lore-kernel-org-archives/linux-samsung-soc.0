Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285782;
	b=KLxGipLsGZCwd03A7zg/Q/V14VqK+s1dkG/6IkFLRA+MUEe5A5HfmB5QOIiDgJ75PdZq
	 WEneYgmUljYiNu/Dif4+G86hcFjwB+O4F2iYeZIjULOL+8Lwp09p6Dz/xjGqd7IPOt3cy
	 q3Hew6Uibi/dgtOINPzEQpZ5Flg967JY3RcNpDfKOyoBja8+aH0ROnTYRMQ1J0inWRopx
	 7BAx0f8uGqUqIxpkZGI+OxYDHJZw1A+p2YluszRYYiJNZVC+iFhkPGLOwZ/dcwb/Y7gJh
	 Ggf6rx57wG4BJ10yMLiE8G2j7DjT56NclgEv1maV0TDFzEduGvyNx7RClIvPs8e5Fgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ParrqLj7JovK+Qvg+tL4/wyw1zPMIEuSmdJXoZ31Ykw=;
	b=IZ6AXi6Ybao/WNoUiuRtH7qofe1w9ugyJxBEaAv1mmV0O4kNyJBWkAmOih7FmG9Hlw+p
	 uCoXqIa6Idv0DhkPvLmMWxBctob+Wm+Y3zC/+nmIHfVV05pziwfEhElZ2FU9FGS9dZOS4
	 CHu2MwDCTEiPEcuVGN9QYTWx7yRZV3s3Fvr6tuowRd30fs24VDaKpExqcic1V98iIsd/n
	 hp8gkFxmE1ou8lzDovMG5wV2x9UcEXbPN8wi5OpTnalFMRJcHFpSCFFXarb/PFdb8/kZv
	 2bVymyo4HgSCGBqH7Lh5hrzZKyCOOv9KAwfqFeUDEbwRzxMHrW3BFCfb97yoFwdEuIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibx7UC8d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98066606A6B9;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibx7UC8d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285782;
	b=3d1XiKioB06cYqU6vs6Atn7rodGGWdsRissj/ew7vmVK9jGlc8lwYiSOCBxEtviuISGs
	 4RjlE9ejpCzYh9SX1NJxv28dN15EUZIxWbIekRkOcK/4qGSAVf9Xt+RFtyGzXRi7C4C63
	 mn5/o9y3AjPbYqpzTJWsA1T0w1dT5e0l7pImL+Cu3DKh7ZyLrLHJ//WfJAL29qFUoB3Ko
	 iVnamr5qOZwvBxFaTpALr0/LPPiqiM7K9qhQfDyJBxOd1ZYX8YtyZ5giY/RhVbfo79IuN
	 ccjhV+ezNoKy4+MeSDZAnr8RSi36UA/fNWuRAw4sgnwSfEtpiBEsWmN3sBzy3kM3C3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ParrqLj7JovK+Qvg+tL4/wyw1zPMIEuSmdJXoZ31Ykw=;
	b=XoqqV+sdna/QXVdZlgNK0QXJ0sH43e4NePhY8j5B1ObgPW7eqTl04MQb9Ia7gRBgDjio
	 Gsn8G9xVYuuc1WMnCihLkSiPfJS7Y2vaUxjp/fQvDp6PZG1/YE6DNezIrJUJFqyBgYzDy
	 HYrUe3OWwIcrwVRqNKgcinugEo5ONSPgZCHS3r094Y7qzG47s+ZoycLc3R7EImMZXwcqw
	 M9yL1b+tdh9zTu42+zp2QzEW3D/84srxJ5wJdYcre62wjYmv5RoSXupNtvAOpzQQuzQ1/
	 4XvRI/3Pp4moxhmXzg2XV7UsoX3/0KiNrDkkb048jDv0Hn5vEoCKVMNSoCzN5vpBfdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C8EC21F000DB;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285782;
	bh=ParrqLj7JovK+Qvg+tL4/wyw1zPMIEuSmdJXoZ31Ykw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ibx7UC8dSNHwQ1Xy9fu6RHNLkZr+1lAFdzIGGZTUPOltd7ARDA2KPQGBzw5qtPyKb
	 t9lfmETIGy8+euESZENpeD3nx2BHTnW0GSNwXBPCm/2ji9a1Xfj0DLAq/q2jHD6su3
	 zrJH3Iggf4B17Snwxpzz0DwM3CqRLtBYEdAbAL3eEBd7/Xq+zdnq9drd8BKxuKi1Dt
	 LUTcmUFwnLuIu74yCBGdkF6GNjcSXbfJGKNJEo0uN+jVl8YEiRe4PdDOxkKQTXtjfr
	 y/BolyRmrwUp9q47MUTFRNVL5DLZOV69c1+CZsg+VfiQIXeloo7/uXFDd5+wpPZPIr
	 xTmQ683Wobitw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 566C257C7B;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:41 +0000
Subject: [PATCH v5 2/4] clk: samsung: exynos7: Keep the PERIS bus clock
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
Message-Id: <20261226-clk-exynos7-peric-mct-aud-v5-2-7487c87b6e8a@gmail.com>
References: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
In-Reply-To: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
To: krzk@kernel.org, conor+dt@kernel.org, s.nawrocki@samsung.com, 
 peter.griffin@linaro.org, cw00.choi@samsung.com, bmasney+clk@redhat.com, 
 robh@kernel.org, sboyd@kernel.org, jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285779; l=2130;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=4ie+ykLSGmAQJDa0sYn69wB4EcCNmNeB3kfHHHfE1zU=;
 b=7BtVfCYcwS8gjRL2OTg9R99NJm4wpyD9gGYhEiuGJOGfOAAxioYt5i+/owwFf02F/ASs136MS
 QO0U1H4Y3KJBYDJFoA3elog7VC6Y1RMQq6dZP8E21r0yhmz5Yf1dEOn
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

Mark aclk_peris_66 critical and save all three modeled CMU_TOPC gate
enable registers (ENABLE_ACLK_TOPC0, ENABLE_ACLK_TOPC1 and
ENABLE_SCLK_TOPC1) across suspend, matching the vendor clk-exynos7420.c
save list. This also covers the already-critical aclk_ccore_133 gate
and the nine SCLK_*_PLL gates upstream of TOP0/TOP1. Leave
aclk_mscl_532 unflagged: CMU_MSCL belongs to a separate multimedia
domain not instantiated in exynos7.dtsi and left non-critical in the
vendor driver.

This also protects boards using the original PERIS clocks without any
MCT consumer.

Fixes: 2cbb51574557 ("clk: samsung: exynos7: Adds missing clocks gates of CMU_TOPC")
Fixes: 6ce0f5cf11a1 ("clk: samsung: exynos7: Correct CMU_PERIS clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index 15f4e28..f9622a9 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -95,6 +95,9 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	DIV_TOPC0,
 	DIV_TOPC1,
 	DIV_TOPC3,
+	ENABLE_ACLK_TOPC0,
+	ENABLE_ACLK_TOPC1,
+	ENABLE_SCLK_TOPC1,
 };
 
 static const struct samsung_mux_clock topc_mux_clks[] __initconst = {
@@ -159,8 +162,9 @@ static const struct samsung_gate_clock topc_gate_clks[] __initconst = {
 	GATE(ACLK_MSCL_532, "aclk_mscl_532", "dout_aclk_mscl_532",
 		ENABLE_ACLK_TOPC1, 20, 0, 0),
 
+	/* Keep the PERIS register bus accessible after the last user. */
 	GATE(ACLK_PERIS_66, "aclk_peris_66", "dout_aclk_peris_66",
-		ENABLE_ACLK_TOPC1, 24, 0, 0),
+		ENABLE_ACLK_TOPC1, 24, CLK_IS_CRITICAL, 0),
 
 	GATE(SCLK_AUD_PLL, "sclk_aud_pll", "dout_sclk_aud_pll",
 		ENABLE_SCLK_TOPC1, 20, 0, 0),

-- 
2.98.0


