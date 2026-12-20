Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757519;
	b=YpZT+j3fpUnDHU1MF0GtCEz149/8jYhYZiVdlYOlQ+9doJLzxT8cgB/yyl8KmDNuKo7B
	 jbDOPlYNj8i52rvjnK+/K5QwfntUwSmlkY7HXfEjHpGJJUq6REDfmrCpBCT7+G2wDJ0Hy
	 1Et+YaqAlijKm8e0NZixncjRmLiSiq/39dAPvSOtCIi2f7p7REtu2LUh5QHXxp8od2juu
	 Xn6A3IYcG2R72xpNCUO8UEXqkZaphQyQK1mHxjsp0KObiovQFMhXNz/uswgt2SevyXeXO
	 S32fN7c2n9MDWcTqo53b2ojytC8gx7LK5sXyS4KEHoDqDdwu2GUYvsr68xsQbLkBO8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757519;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=v1e+vRkkaYRh+Nv+i78slosYpB8GwLgqmu5cwiexMKo=;
	b=zMGqw+3GA5cl/RoReYe9f4x78esqk3V/sZe7DQCPlFm5E1tPSuZy8362ejMKfMYuOpp6
	 ZZhS/tal/KgxYZjNIMOwvcTd5BVr+C7iJ+WnN3sDx2AeAhNPi7BueuT8KhHT1xeN07QJp
	 MgpOd5IsNLlA+4wJ3+qR5JP9YYR7+NEE5n7B9MUREgmcdOIbot0K0vFZ1RQTdbgIspKqa
	 rhCgCExgFS0sWszNj2EEAKsbVWScNgelyKsm20nAG6DE/HNfkbriXg9uZTbLhGyxtKjus
	 +ytAy7viv7zm5dKMn5UyTl2HVV+u5jWpupWO9vjbkwaMGN68hHIct3QR0eukJOwBR8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWZ8TaSn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12540606A31A;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWZ8TaSn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757518;
	b=GFWCEW0FTkGzg1eKsYnMjyo9ps/5iJzsY1VAm5LJbsjHSBwaDsK0NDCjvfZbbQRfCruT
	 yXpNFvAygw3a8A7DZ8+2p+3t69MXJB1TOBbHxGeevArF4jUGEJPXfYw9xPLSo1ncMAKX8
	 IkmV+n6oRHdo7XfgLwR/J+mCMpfrd9nA+dIjjYCDichcBhq80vf+mWumlH2CgAcLHv/gF
	 A9Ek2zOBRyvUIpmJjKmvqN7uMqoMw9+niHGWAd00fH4D6X7oHgMPne8SaHBjj87FNP7tx
	 af/PTgKX27v3NHd7Pw0hu4mLvRdqylqLQZA6xO6kAG24GaEtaQUF+UtyqOrGp4mS2Nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757518;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=v1e+vRkkaYRh+Nv+i78slosYpB8GwLgqmu5cwiexMKo=;
	b=nvqjOMEun+fGG9oNNzZti8tT+h+2CnkYFGNShXVRgymKvN86HNr5ivXxMAjmtaGw4xPx
	 uHNXFVCZsaInk0riTDjxv5PQzCRS3yfglC3Zl1ty7aqIGXpdh2AT0fSinmLiYp42+ny+D
	 2WRDfxfmDU2NqphOB5yJQ2ahfTcKjc4nRf40hnWPtZzhO0EMusgSxORc+PpxPDZKSx8GE
	 i7SfYlNl3VCTxzoqthYmGLxxOmsPgKXQRchK++4UXIgexB4on06GjoB4MlgKs6X/cal2V
	 E1UTTzvBGXfZjRFPXCA5hxmTxdUvh3G+kKO4JYppkO2h8PWE06JEWaxW+FuLSVfWpug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 220631F000D9;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757518;
	bh=v1e+vRkkaYRh+Nv+i78slosYpB8GwLgqmu5cwiexMKo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FWZ8TaSnLUVnJHVkrx4I/wOxKdbuAyUp2/ZEVMvw4yheWQgvzZ18xM2uBKJG3JFDa
	 KbcMsSHXf1lpCuRFR7lhx5GOvXlZ+myECA8Ibx0jLw9/2gojIR+mQXgcT9kylsvrUP
	 gj3QcDXlNA+jI83PPAS0IwBr0JFr94vt5MinIiy8HU6wigGClWwPlNkDmmIk/wke7F
	 xXJ7gDqDjwh7vtp1oNA/FzOeIHNZaR1U7HA6So69LAIEL7wGVkW93aV7Mksm9tjaNm
	 sDaMjROKTU+Dapl94CPFMcoZ50FT/AMedMs/KGD6BTKOLbbcRyELKDAL5s9eWIiM+i
	 pVBDvQD7jhuRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A331155BE5;
	Sun, 20 Dec 2026 09:05:17 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/3] clk: samsung: exynos7: Keep PERIC clocks on and expose
 MCT and AUD
Date: Sun, 20 Dec 2026 09:05:16 +0000
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2kmgFor8imHRTgetysO2GAzh3
 63i8iT33LNCYO84QJOt4PnlghuHBMUhA7rq4cLobGIQuagKIXKkxx15eQ9jUDgll7CniHq2aE2
 lDdHJlIYh+ZPnzi2/73O7c5jNjSl+D/8Lz885ReM+A6MDI41972KT5SQMKVaqq7VM9dJWVh+Vz
 mWdqGNlrTQsJLTb9gGVfylUyQAAAA==
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: krzk@kernel.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 jbrunet+clk@baylibre.com, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
 robh@kernel.org, peter.griffin@linaro.org, conor+dt@kernel.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757516; l=1234;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=AvDissUGOPedCLws+bI3WnBnZfYpXrR4I887iUeIdDs=;
 b=YB7GJFc7mK3peOt4jfuw3AsJ6gJbD88tEiMqiSaypGGIgjNvcoSQ6x2kIe344mi9D4kqkh8U5
 rjE7/8O2VZDAnXInYlOjL7ucckSRRoTvrMf2pFIF10dltfGJdLfN6vn
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The first patch fixes a last-user clock disable that can prevent
access to the PERIC register banks. It can be applied independently.
The remaining patches expose the MCT gate, AUD UART and the SRAM
controller gate needed alongside ACLK_ADMA for LPASS reset.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (3):
      clk: samsung: exynos7: Keep the PERIC bus clocks enabled
      dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs
      clk: samsung: exynos7: Expose MCT, AUD UART and SRAM clocks

 drivers/clk/samsung/clk-exynos7.c       | 21 +++++++++++++++++----
 include/dt-bindings/clock/exynos7-clk.h |  8 ++++++--
 2 files changed, 23 insertions(+), 6 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


