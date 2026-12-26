Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285782;
	b=dDuLg7PP2xLMI9tUgDJiI62Vcus4h3b5CFXO9+fbC5QTwnNy2dejpNRP/rSOAtOi8MkQ
	 Ekbiy1mDRidPoHSQava+ECT8nGaW6Tf6g5EHNUyJoUXX8WFbGCJWthRxOs07/ppqfZYTl
	 THoZoivFTKGeilS2wCkGIpN+3s2ar6jkXDksbgSIB2ci7BW7ky5DEXDzkZJV0Ai24Rn/p
	 Yd7MvMSgoyvXtz1hiazo15ocN/3ziquv9meB2Jlv+Eel8DZUAjwTXzg8rSPtL8zoOMbbI
	 o3I29ebxZnQnzj3KhRuwvDfwD1JGjt328dm5ahE01rqV4b1EBW/Wb2LuAp9ORymGwVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PX3MMZQYo/+aabygb4yjw8K71Tgp22k0IJnQ4PbPN1Y=;
	b=Wktzx/MTDj1hG9UT18dIbTahB7tRp6+PIH0kxVl9t52gwj8M/d8T9zLYbGTHbSCrtUMx
	 ITMG6Mo8oHolxCzkghd1uWO1hRh8/hCsfVKbdSZY09Dqb2mLANHk5S9JKI5hyJTye37s7
	 O0AvodBcQ4niqPs32oSUMUVMUnwy16NPWyg7inmrylWxkLEea1LVrRIJqM+whitsJaztN
	 6U3g0vXg63nkWOqNWJCTRPtpe9bIAQhE+8Xo4vcOMMbz2mSvgELOS5O0svDBcpqM3DxXm
	 btUrXvv5o+XM3LT1GOJizk2ppSGV1Uly/YGMrGyQ92IUHdu2uMDYkDSmI7oWl6QtLDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbgmN9oO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DC460A260F;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbgmN9oO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285782;
	b=StjJKyVS5o/WPIDlVzo2lIiyZtwNiMR7tnSu6YWicn0+6XHJRb7L7YA67kPL5betiqlR
	 +MneO3eDm33a73RqSZJt22VosCObho6obvW6MbXjwNOCwUPya6M+p8AO3+ntGFnbq+5NC
	 pERcC3FQAq+tIBR/d3eM+kE6rqBDOo16Y5OH8AqWekfJYxni9dDbvbOSqRQPruuubLdkh
	 ojXHqaWJXlMGWosdYIv3mAzqpVPrDaEs8sslIZpgjeOsvmCV7radpZxkXFF/gSgujGYlo
	 Cr4+xwTGZuNroLYGjG+1kzbR8mY/R3YGLaQ3llgSunNn8A0Q7uCZNwakK6FFAuHOkPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PX3MMZQYo/+aabygb4yjw8K71Tgp22k0IJnQ4PbPN1Y=;
	b=jlOu0sOcnK72ZbD7SZgJ6QGjBD34jzERq32MFKd0PaFATdW+l6rrM+zAl8V0csVJzRz9
	 hAU8MBT3iLCHgTxKuMuLjH+5VARI4RgMlsmU7DWGkMT2g4SGNeuD791v3koxIcmVsPzRH
	 y8D0HfXrFpoI/AQfPKB7e8DL2/s/op5bRYCFNPgOC2Udso9fUJFxAbnpYz0/N013u+kZf
	 Kyj/tDSY7+17HIP74wa+mgkE4pBsn/DcTXzGKl5yhH6Fz8mBWffAIHf7fCWFfKmrLV5pH
	 ofOQQ1/welAXQTK0/xUq+4gBZwA3iN6t2nPQaWJeknJBEuemaScBLyTRvAmJKtn621g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14F141F000E4;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285782;
	bh=PX3MMZQYo/+aabygb4yjw8K71Tgp22k0IJnQ4PbPN1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nbgmN9oOk4MZr+dppMEBbi8xgo/AzP7XN1y66SWcfiGWwTQf3yOXTXoqKGiug/d7f
	 k730bIWO6qS75pHoN3IfDJ8Nuv7a4z2l2VKB3+FFu91WLyAd8d3NLtIPOaKTVQyLaE
	 /gBPm1SGtaciLJIOTjMggSU6LU4fJ3aQnYwgAgAS1UTjKJWAzlfjny1gfzkc3M5g1O
	 w+X2t60ZZ/WYCTgISlDW3aIbXYMmv4Y7mZQbD/y918MoZgsCYM6No3KuIiI5IPXROc
	 5LNsSnXl1UC+G5yd+3gggOMCmPZvhydRfcGcD3PljVzo7Uprmxs59B1fS3S++VEwnl
	 TG1EP1RUGyU9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 968B357C85;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:42 +0000
Subject: [PATCH v5 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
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
Message-Id: <20261226-clk-exynos7-peric-mct-aud-v5-3-7487c87b6e8a@gmail.com>
References: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
In-Reply-To: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
To: krzk@kernel.org, conor+dt@kernel.org, s.nawrocki@samsung.com, 
 peter.griffin@linaro.org, cw00.choi@samsung.com, bmasney+clk@redhat.com, 
 robh@kernel.org, sboyd@kernel.org, jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285779; l=995;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=m1hH5btnz/8KYcA5Oke1zFbyskQIL+zPqsH43wnHEN8=;
 b=3aqTXHQ8qmFkTUbyIU1dBjMARR+7C7EJrLmJoxFFyvdNkuUgLo8DdTYC/4GM6rAa2vwDtPMtd
 +Gj+2lxe2Y7C+sy7VzRDVrHWeJewa9Fnl3WodrdFDDSRf4vv3Xu7GU5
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
alongside the existing audio DMA clock for reset.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fd13247..9be7716 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -119,6 +119,7 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
+#define PCLK_MCT			6
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -190,5 +191,8 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.98.0


