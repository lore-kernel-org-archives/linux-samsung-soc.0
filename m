Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778445;
	b=zUPSsYtWxqzlGU/CTLr9LXGAwCvgNeZccmC7yd7jGQ6decuRQRCUrCNGboguUT8AvWJ/
	 3l7PJsa0YvdMzYPcVS1z1UsDc1YjbelyQsjb0n075zZTNmJfIPAnHEo02cam2wrQOa46D
	 8LIoU6LFuWd2NJwiPVMHMKfyBW/OSudMq+s9ukSSv90COI2mKXS8Tk72TSllnTqWgeeC5
	 MReLGLmQ1fXUu4NRelT8B1GhfKl/+OrAtsMnOBhKdG0zSAyvFMcNPrR7oNDlkbHWGJu3O
	 dxHhbbYM0a4qxnrs1blsPReoMGBwYy20ByTQZD/sYPqOT4OgvUuXdb91nfyz7MQKKSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778445;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=icW6QkP5G9aOH0cRZG4P540JmXr0BAzafZ4oJJgY8zw=;
	b=ptXI4lmZt5cPY1rU+yppnZaaxv7e11ypFbLn73xPXaddmRTUXYUKf9KWBf27IeMhZrxk
	 wlwhgYzayjbsrL4dlLtptguJE4cGScbhjUzUW3l2jYtIDcGCvykN1gkFsfmZN8Q6WTUuF
	 S9PZltlyZAv10+i7EpQBHuV4WyphOVyAQK4jJJScRzVzpQmiZOk+0nMzBkD0Nmp3oJ2Hi
	 vwM6fwkGuhOsnXMXdAVDfi70QgYfMRRd1j2f7hOl19l0XAQ1bNeknhFFWLYv2BZ/l/47o
	 sfFNVwI1T0I/vvXQRKvwrFv2YH7UGwxH88rjJCtOzDq8dPwBJBQvSSuZ7hCrL/38X9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHAjRCQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A7D606A325;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHAjRCQM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778444;
	b=nuu2piPgK8L+O0FYLaGKtEeoJdOJ9icDeGEwJO7aHk3zdc2xP80DHNKvEIUqnAvzD+g8
	 AR5RujJn7VRn0Ws+q2sB2GaIPHo5AqYN2MDK4Q46W/sjP2SrtpuBNmfF/CvDtEs3wXE3S
	 WDMqv/rkFplr3cVflsXUxGeUlaRo7basiYnpSE2lrCEa4VsEswhQjHXI+4I+nyrcPTyZR
	 GGjgGc3Hj5SVDc+t3nxLtIQ+WqBTgMKxlF3o4UCySgxF+SqeZWH7f73z4/iBgokvEafQT
	 IxKUF+JMrCmbG3EZiiV4h9+19F3XN2NpmtZTs4AXj9HZxB3663UfPx+KzdrJFHP4Xyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778444;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=icW6QkP5G9aOH0cRZG4P540JmXr0BAzafZ4oJJgY8zw=;
	b=brDEhNwjgcMfuYNUVtGsBmaS7h5MiRg4nCDZu/evpshbKxqbhyhRe5ruRw+F3nWs35vs
	 8xGnBaGk/H0Suv1GUSeJ3gYU0Lt+bu+yqLreFcUrMp3NoBUf1rajknZfPzmcT5wvRMSyC
	 ECg3oHMFX7FWBM+sJlUjHACT2NWXMCfusu6zdW3oap5xnPdiolh81Sy+1MJs4sO2/J+U2
	 ZzNWMnn34BWPR5WXNg8/P8y/e7EloIZze7ZOfxGy9XZrWaRMGgRfWwgk6jIIQC0MInFeB
	 nXucDWqFruxweJYBsQfWLedPKsDM9rCY4lNLD1Z9hbCqNPpXM4nDUA089KDvQZmR0UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C08F1F000D9;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778444;
	bh=icW6QkP5G9aOH0cRZG4P540JmXr0BAzafZ4oJJgY8zw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MHAjRCQMBaJne/YKu5Y4HQhftZnED7ypvSU4UDeABNN1zGiZxvuHfYi1nzUITTBgd
	 726GvJhyhJg+yBlmHvQ0Fez5mXqjVEIjNAsIqOI4pq/AtCYxDKN+gXSFkEvlFvDnAD
	 epjHrYSasDG4fFWzlYeqoBxzvbYhccxdwkNklebOmnvhsCuBXf3zI7fHCusjBGW8OD
	 CmlAdkKkdCHR6q1Rr8IjnYalJoqCASclueERZNEARyK23sUz1/nev9hpkXWCi8uoWx
	 Bgf3OCUqN68x6w9asnyiHnKxg7R99UA0KnPHReFBv+yOF+Acd4LVquaB1KF7Q5/E4L
	 9zkm2QlcCWvcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F34B55CF6;
	Sun, 20 Dec 2026 14:54:03 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] clk: samsung: exynos7: Keep peripheral buses
 accessible and expose MCT and AUD
Date: Sun, 20 Dec 2026 14:54:01 +0000
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQY7CMAxFr1JljVEaSlNYcY8RC9txIUBbJkkrE
 OrdCWUOMMsnfb///VJRgpeo9sVLBZl89EOfwawKxWfsTwLeZVZGm7o0RgPfriCPZz9EC/d8y9B
 xAhwdOKqRmHe0JVH5/h6k9Y/F/XP8chzpIpw+wr9EkN8xl6ZvTBFGAR66zqd9odkQW7G2bbDK7
 VtXO9xY1FWTqRXrXEViKvWxn31MQ3guj0zlIvvH5qkEDbgh07rG1Vzy4dShv63zBHWc5/kN/47
 tIyABAAA=
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: cw00.choi@samsung.com, krzk@kernel.org, sboyd@kernel.org, 
 s.nawrocki@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778441; l=1431;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=SWx1xJWzVUmds2IsAXaB2hb/wWT9HYUELmtsLwmAedw=;
 b=9AI6S3+iw+QjjcbMzYLFyaMWjZEHxjxAjpkW3nPW70nUR0Qbt7ExVyMaPHIjrOkJnFn8ZBMUP
 JZv2yimmVXnCtpkxk6LxjZz/sBaVT8YZODw8zf/FwYOFkB63LC/wSn9
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The first patch fixes the PERIC bus clocks independently. The next
two patches add the MCT and audio clocks. ACLK_SRAMC and ACLK_ADMA
supply the SRAM and DMA clocks used by Exynos7420 LPASS [1].

[1] https://lore.kernel.org/r/20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com

Changes in v2
- Register PCLK_MCT only after the binding defines its ID.
- Keep the PERIS bus clock enabled and save its gate on suspend.
- Size PERIS and AUD clock tables locally, preserving existing macros.
- Link to v1: https://lore.kernel.org/r/20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com

OpenAI Codex (GPT-6) assisted with review, code, commit messages and
local validation. These revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (3):
      clk: samsung: exynos7: Keep the PERIC bus clocks enabled
      dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs
      clk: samsung: exynos7: Keep PERIS accessible and expose MCT and AUD clocks

 drivers/clk/samsung/clk-exynos7.c       | 29 ++++++++++++++++++++++-------
 include/dt-bindings/clock/exynos7-clk.h |  6 ++++++
 2 files changed, 28 insertions(+), 7 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


