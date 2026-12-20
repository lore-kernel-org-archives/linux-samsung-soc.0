Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757527;
	b=E0wDBVfBGSi6Qcx2iRcdwnF7p1nj91bUnuF8eUbhXE7UbxGV8CPGpivv1cZIr7wIRxuI
	 PHExAZ2Rilxsj6Am4Uhim8FZ9loc7TRR7woMh44Xs9HQvw3sGcpCwk2v5iaFXd46gzo1+
	 wRVm4bbYH3r8mrGH8n/FFeNDsodbKzawTQYMSAATV/szH3ekNN1rO2ujZ63/VEz6h1JiE
	 xKcCQGKbEhdTABoIgUtKO9KGS0h2ZgMptgbzFqWfXS8HW12qZyXSdCI0prTm7rmvH8jVs
	 2bvGgF8xVaEfIQ5VMeZ4wLOMeAbldZKMlYyD+xGmmH8jk6Z9QmRrcH6ZdAqBZ9CsrOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757527;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rhBNhuncx23WyBkxkoUqfz294A5YK2tOWj4e8xfXgv4=;
	b=SSV3CaOFqGpEHlWa7fCsxeT5ntVuorrN6FRobw8ZSPd55Vt/7KlYpiMf4hsDBqg3VTq9
	 G1CiNu03QtSEEmJS0tKiPPxVLoRQYNOOlbdvs3c62Ilu6l8RHRrKkhgPOc95eyH7Kjzrn
	 eV9muMmc+Xb2pBaEJYMDuJ/2gDEE0uUvfzmm1ESkRVdjaFmQeR83riH9xbwUmyrdy41zc
	 mWYX2McfuDHexZ1xM4SBg+Bii9Ywsw3mMBncXEyWRUGl8+1n3ymRIDmf1dd4wfG69PvCJ
	 y3jFY4rhjeJZ0F3hVOL76lAry40mo3PVXE7tUQmI6CeOLCCKf2r8/M3STuteZcHrz4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcS5DM00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27009606A32F;
	Sun, 20 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcS5DM00
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757527;
	b=ARU4Byx42brn45O+6l0stjOMCgEN8D+wGm/8y5WXzWzsJ4Bq15xy4Z2c+N43NasttmBJ
	 X0xrkOzlMyxnb+BQc044dqtPoL8wbmZD4eYLIURQeSgEvqYRIHR5TblbKBITTECnTw+rY
	 fIb4kSZBpkupn4ABpu/T18U0j6cs+a1MuqTR8RKNqA1a9SLFwKRZasbgZg7/SCyD3eIk4
	 1drOUfiiyJiJdBR20BwlBndRFgd12yE3mOPfUEPtiQCiy2dNgUcbO5jn73NCgmhCX7Po8
	 mwzS8KLvS3oFVuUdziTF/Runr+95FSOcjmAoGTuaIwH6m81/P5+s4AfRliT+bcZzgCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757527;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rhBNhuncx23WyBkxkoUqfz294A5YK2tOWj4e8xfXgv4=;
	b=vtkvj7ksoSoX4NisMyzcka6LHVY0V2tpkd0bXdXk5ugoYtbRou1D14YqUIdQzhvffZlm
	 RYsSbRfaRrGARv1IoIOwaMJViFdFARU5AI9yJaFQGj85T4nsnUUHRArrQv0zOQpwY4jUK
	 h1o4sS1GIH6GDeF3oaZgi9gwxxr/TR+QKigEmwCHlvo+8bspj2vc1KJW380Bt9PeYwcC/
	 4Iw6P4xiTztI317XH5ngj7Ar3d9FqJG7tIBM7yX0t4FZKeUbkPiJHmLB0Nl3aCVj0UPQy
	 GYYtZ9y1ETtgHfK6fBiShDHQa2p9j5T+CisuplcnO9QA0PGzdY10Klewy/r8q6LvuvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77BC01F00AE7;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757527;
	bh=rhBNhuncx23WyBkxkoUqfz294A5YK2tOWj4e8xfXgv4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WcS5DM009kbWsAQk7DOywfQxdUhDZdZimbR9cxaCqHrjGXcCvz2NhRH4IPF9zpNzH
	 IaTCXcIcYLdlUgeu5wdPLMgVfDLyERlgvDbNFC7Yg6hfP0IXgPue7WXn8TgYDkRMaI
	 1yY+Fz5KhXDTeZ9F0nlJUdnJRcB2jP72x1hbRLoA8Ou/nLHKn4eHnWnCU2X1GjtZ/0
	 caoGhjFoJ5gWA0PD2hFoDtEwaNv5xsPuKWKSfJ/ia5JjMLasOLG0Don8XunT9p1MCV
	 zZ7cdoW87pZsr6Y1rOj+5u6AmIqjIVU2Y3eTpZccSbtkofSgVqS6XWVQKYaBCFZ0L+
	 altHDu93q9rnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02CFB55BE5;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] mfd: exynos-lpass: add Exynos7420 LPASS support
Date: Sun, 20 Dec 2026 09:05:24 +0000
Message-Id: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2iYwFor8imHRx1Rr5GEHDIbw7
 1ZheXJvzlmBKQZiaLIVIr0Dh6FPUJwysHfd30gElxgwx6pAzEXnnaDl0w8snqNmPkDJtKEnlOW
 l0hZLSIYxkg/L335td+bZPMhOP+XxiPSaU3bab2A0k7BD14WpyXKLxipSytdapn7pKqfPSueyT
 uRJOSdNakK7bV8OSUxyywAAAA==
X-Change-ID: 20261220-mfd-exynos-lpass-exynos7420-2fe24596ac25
To: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
 krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org
Cc: mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757525; l=1176;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=vCjxfOKf3PSN78ITcRZp7N/7KLnOucK6NhDOEV4d41A=;
 b=zntUqfeerSOFJgkZLUHigYi4F8nAGDiFslTWQa5L9V+8xBykD8eNRW6urCD4nOIucjZSj7bql
 +ChN6mUZPuODAlMBcIjEfKi4ZruVVPfmj84RSTErMq45RACtH8WR0vp
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Use separate LPASS clock sets, interrupt masks and reset order on
Exynos5433 and Exynos7420. The latter uses the DMAC and SRAMC bus
clocks. Its board description needs the new Exynos7 AUD SRAM gate
from the clock series. This is a runtime dependency only.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
      mfd: exynos-lpass: Add Exynos7420 support

 .../bindings/mfd/samsung,exynos5433-lpass.yaml     |  58 +++++++--
 drivers/mfd/exynos-lpass.c                         | 132 +++++++++++++++------
 2 files changed, 145 insertions(+), 45 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-mfd-exynos-lpass-exynos7420-2fe24596ac25

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


