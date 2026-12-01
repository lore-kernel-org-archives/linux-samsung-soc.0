Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165016;
	b=kCGacViQm5E4ukPkxWC41XPdBmFqvhcVolIaGPx74olCNVKETo2ksfbAXC1EyW/cVGuv
	 YvUTF/koOQyDdNXIokUNw6BVqLJJRSRHEUY1NSUHFnCPaJEHvFF8VZGtPZyL7kpKqm7eT
	 T1+X8jDw2mL+b/oEKPh+cymhoLicljdec/BubDJNtL4V2eMxxI56zyaw94FX8Ef95nBD7
	 Bnf0P9bA5V00dgpxygDYrvgmAYhQ98usP/nvdQLeCdTwm46Y/CrgjGkKxktyx8ckJbk6P
	 A/2s2JQJZ3tWDRMzlW4CG7vXMAyLY+p8R7NvIZTCfJGOSg4gpoGc3mqjsvX+r+v9PtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165016;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xRjsEoiD7+9Auz1KauA99BUcSmXEgTAkL8hypcCL3sQ=;
	b=z4tKwScdAKa004QtJC2WxP5kEoDvtws/IDliorQUh/HUme8l2qYcsa5e9L3Ite+3IP6H
	 0+ATMQm6BB6LJn/9ymqM/0+eYFdj2Ljql80j/hDIFN6b4FwLzEFYq+gTkhJHtFIJz5c0b
	 EZlO4a3g9XHtaRfmehe0XyfJdqoZwFJzhIZM1S/5Q1Rhpbhnqk4X2zHnjZVTcIsNIBfa3
	 WC3tySDRs7YJE1AULE6LeJYtoh0hIeYxae1LgMybeL0RziayelfZS1+GhQlSvKLHQsgdX
	 Q0scG0HBG/vHdDxfsahFrplMFNpJzD8hhwDKEtlu3SLt1vDCVqMZ7aazv+7Tzm5Qegg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOde8m4S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069A8606A31A;
	Tue,  1 Dec 2026 22:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOde8m4S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796165015;
	b=nVjivED/QFyAtamnsYEnN3zDSijsuNJrTxXaLG19MGh1dzGYaQ7x0yBT12lc1NASfVc3
	 jO5pd6djtNXnBh+b1UM8jiFCGdlkI1pkZHz7A7AAb8+en1tmpg/8LFyO9a+HP4lxZ/8b4
	 sI1J5oENJVCb1Zhh5TOmbBY67HOub3roW14uj6S9csE9VnAD3MEhkj/hqX0lNe0O9RYq0
	 UlFvVDBj2YIz3dtecSGQSUx2jrdMuwA2SpnqpzCHVz4beg7pzpa0G99CdUxlhcTOYtwkE
	 BXcxKxedT0kk4w6pfk7JwbxV/cS2Dt8EzAafxmPbpFlfacXTpI+0IM3PQzb6ptb9fCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796165015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xRjsEoiD7+9Auz1KauA99BUcSmXEgTAkL8hypcCL3sQ=;
	b=NjtC0ZRCgWd6QKEZMWzZ59obkJfxg8Jp/R5d+BE4KQn5BKKPZ3KHRCvhgckByOC+c0eQ
	 nEgIpKOothCKG8X/LtBZiMdDqmvbhJe3L8Gv0FYhpHiMaw+2JkiDfncqta8zE7o3Mvlpu
	 RM4CmbybNzYPXEALCK0TLlbfMWGgglY33m/OPsV71hdGMd81ZQBp/AH9Lxh9wBxPi6rv1
	 pDZpOAzRP371mDpDjc5oQyPo1RRi74WQEdnMKBVuw7wdQND1MnbY4Ownwg4tLM5g7dqZt
	 RwCMBMcp8hEmY6HZJDn8AMq1zCbEJSDaqS3bebCt/q1LOYOrOsOWa6aMp2bLvXNM7xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E775A1F00898;
	Tue,  1 Dec 2026 22:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796165015;
	bh=xRjsEoiD7+9Auz1KauA99BUcSmXEgTAkL8hypcCL3sQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QOde8m4SQ6F+auSFqoIRiLLSGiu1os4tAXvbst14TTndaUH5loORiAyhXCATlaPnh
	 3/lm0M+SB5DN7hV7r24s3rhardilzXq+/syc0jsJ6o+tmnS3f5i3L5VCzfOZehIxCh
	 O+Qy+wXKYVr5784c+A/YbOGcxJFp5lOUkGqvVEibYe+t2SUWChcu8bsELNJx9/b/JA
	 ieBYRu2FyRHX890UdkTqCVzJWzJJvtYe+FU+tXyrnrF1i59BAlXNE1f5/Sv5WhMGYZ
	 +CwblHp497+GQJojjD8PQtMNUEqJntJ5V9h0/B/3h8Len2m65IfmvAscqMqwmAKMGH
	 aQmENR4feM91A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C2634F128;
	Tue,  1 Dec 2026 22:43:34 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 16:43:34 -0600
Subject: [PATCH] media: samsung: exynos4-is: Drop extra of_node_put() on
 endpoint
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
Message-Id: <20261201-kbug-l561-exynos4-is-v1-1-3d65e3367109@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJZND2sC/yXMTQ6CMBBA4auQWTsJLdiAVzEs+jPiACmmAwZDu
 DtVl9/ivR2EEpPArdgh0ZuF55ihLgX4p409IYds0KU2SpcKR7f2OF2NQto+cZYaWdDYprUutN6
 FCnL6SvTg7be9d3/L6gbyy/cFx3ECtTiKjHgAAAA=
X-Change-ID: 20261201-kbug-l561-exynos4-is-6a89abd9cbd3
To: Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Jonathan Bakker <xc-racer2@live.ca>, 
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796165014; l=3586;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=agvl0Uu7R1ZkGVlX+IPXIcuJybJTrrOcfkiQvcris7A=;
 b=/UspAH7dpAamrRiRFtSE7m6DuqTGnkAvZXlzyoTeE+nHDvz4cSaGZR1/z4W9L1XNQS7gnnz9h
 SEF+BEeoeOQAGt5Tzhth9t9o+sF8IeCMVU5PO9EmiIpIxvUDewomVRj
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

fimc_md_parse_port_node() iterates over the endpoint nodes of a port
with for_each_child_of_node_scoped() and passes each one to
fimc_md_parse_one_endpoint(). The reference on the endpoint belongs to
the iterator: it is dropped by of_get_next_child() when the loop
advances, or by the scoped cleanup when the loop exits early.

fimc_md_parse_one_endpoint() also calls of_node_put() on the endpoint
on every return path, so probe drops one reference more than it took
for each parsed endpoint. With CONFIG_OF_DYNAMIC this can release an
endpoint node that is still attached to the tree, which
of_node_release() reports as a bad of_node_put(), and leaves the
node's refcount at zero while it is still in use.

The helper started doing this when it was split out of
fimc_md_parse_port_node(), which until then took its own reference on
the endpoint with of_get_next_child(), and kept the matching puts.

Drop the of_node_put() calls from fimc_md_parse_one_endpoint() and let
the iterator manage the reference.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 18174117ba18 ("media: exynos4-is: Add support for multiple sensors on one port")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
An alternative fix would be to take an extra reference with of_node_get() in
the caller and keep the helper's puts. Removing the puts was chosen because
the helper never acquires ep and the scoped iterator already owns it.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/samsung/exynos4-is/media-dev.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/samsung/exynos4-is/media-dev.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos4-is/media-dev.c b/drivers/media/platform/samsung/exynos4-is/media-dev.c
index 2e08c4435859..5a1d945580b8 100644
--- a/drivers/media/platform/samsung/exynos4-is/media-dev.c
+++ b/drivers/media/platform/samsung/exynos4-is/media-dev.c
@@ -405,15 +405,11 @@ static int fimc_md_parse_one_endpoint(struct fimc_md *fmd,
 	int ret;
 
 	ret = v4l2_fwnode_endpoint_parse(of_fwnode_handle(ep), &endpoint);
-	if (ret) {
-		of_node_put(ep);
+	if (ret)
 		return ret;
-	}
 
-	if (WARN_ON(endpoint.base.port == 0) || index >= FIMC_MAX_SENSORS) {
-		of_node_put(ep);
+	if (WARN_ON(endpoint.base.port == 0) || index >= FIMC_MAX_SENSORS)
 		return -EINVAL;
-	}
 
 	pd->mux_id = (endpoint.base.port - 1) & 0x1;
 
@@ -421,7 +417,6 @@ static int fimc_md_parse_one_endpoint(struct fimc_md *fmd,
 	if (rem == NULL) {
 		v4l2_info(&fmd->v4l2_dev, "Remote device at %pOF not found\n",
 							ep);
-		of_node_put(ep);
 		return 0;
 	}
 
@@ -458,17 +453,13 @@ static int fimc_md_parse_one_endpoint(struct fimc_md *fmd,
 		pd->fimc_bus_type = pd->sensor_bus_type;
 	of_node_put(np);
 
-	if (WARN_ON(index >= ARRAY_SIZE(fmd->sensor))) {
-		of_node_put(ep);
+	if (WARN_ON(index >= ARRAY_SIZE(fmd->sensor)))
 		return -EINVAL;
-	}
 
 	asd = v4l2_async_nf_add_fwnode_remote(&fmd->subdev_notifier,
 					      of_fwnode_handle(ep),
 					      struct v4l2_async_connection);
 
-	of_node_put(ep);
-
 	if (IS_ERR(asd))
 		return PTR_ERR(asd);
 

---
base-commit: b4e3c4b6a36fd76f57bf3e48638f68ddecc54ba4
change-id: 20261201-kbug-l561-exynos4-is-6a89abd9cbd3

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


