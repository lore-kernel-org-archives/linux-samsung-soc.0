Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813313;
	b=bxM8rRuB9cFIbXCB1QeK9i9K6AUliELcdLeYZt7owO/dAE62xBXJ456gb3cIN48TdXMx
	 WM3dKqyZDC715Reou9JkwtPrq//06snPADSTfi8yBYMkpOpEBGwk77A5NjFI8WDeLno58
	 VDGxVPV0Xy5ll62lhzqfdAQM8FlI2K7PmEdm9lphFRbuRdvmEuUhPzIRgnCHUPSgYvoMb
	 khU5jewjd4IWqa7z7FcS3M7vnLwdyQmNYCd8D/+HKEOiOzaFpBkV0fQmHptMkojkz5mQ+
	 ZLJX7bgQqjfmqrGQeFK+SZReh/6Gr347Gsl3Qpa8x2CnApVz9NsSGvEIpKuR66WM+JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813313;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aMCZZyWvaEjmdkdBh6tmVcWAVFXxhPF362aHP/7JqXE=;
	b=4zCSooX0F5+tBgStslsCRWwx74ikfbPsc6vpIyfIaGENhzTWeIwDk+WMdUHG3wJ9pvo6
	 /NLvX6OGI0Pwv3v8OJRxLj8RKKYhIIvB0PACurjq5BeXFKFWIGvBvA4wCEaJ1PbfZTmdE
	 0i0lOcsmxD3J6stBY+sFSpXwXvYrnPxcuCzt/EJROE8cwq4UpNxNWLofOrpH2tG2tEqBj
	 A8Kniuxzn6Ja05EmVtHMP+SgAsVPtFBKOmsDxMB3LvrR3nfNCL9jP3/8dSH4BzazY3Yf8
	 Wuu2SU4ng6GAy4MN5v7Ej94zNPc8/2M4IzsiROWcil27e1TYCkJZZ6dzmNo4L/URCmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbHrB6MH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996B360A2625;
	Mon, 21 Dec 2026 00:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbHrB6MH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813313;
	b=RRR8XylbZUgDmc+tPMl73BNbu1Il0ZiPu5ZwQJE8UP8gXX/EBfB0FTDzgGHTbubf6ylV
	 4oTS4+Avnk8zMdPxT95+H1g7wjLn/LWz0u1TRC9JOyfFO2k/Ze7gO7gRpHgTdVlmdhGWQ
	 jR4heJudMZIogDCe8pkkwj9oKCMoGvoPdgYmPLXfHsE9EPqvH/W8ZqXS67UACmOU6CnXQ
	 jIkxZ8Pb8HTybyWvTV9eeviv0zJ2Z1TsPFsLleiQVKZuwr/0mNYaJZYWnRERQasmhmtlF
	 +0q8rdlSPOr/PQ4x5GBxSvLJh4dxnssZC0got4gI+iB5e3EAbRRhI0k/sE+ZVgRmeSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813313;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aMCZZyWvaEjmdkdBh6tmVcWAVFXxhPF362aHP/7JqXE=;
	b=hc4T6U1lUoArWfR2iNXkDspSMjvxX8eR0hFcWMZ1D00TsO/6RvRLQ8FdtZyLt4TDbYdv
	 5J4u3uMT/AQwY/XisF0iNJ4gE6INW63A8OiF3e48yjsUCmXhUm8RmGn2eZBeZ5D9R6vjO
	 OCu/gjDYH6JuCDYMkPITAnH3tLzZLE+mAZU+eMQXhqw3MpsXCbfYvSuGNWpJ0qJ2jC+hH
	 A0Vbn3VA4tzQnbpsMMbN8E0xj49F109rctx1p1nqMXtgFQK6YGOkTWWqrPYIU83cCXl0n
	 GdGzNg448DY8BdWrR5fa0ogltPHMbLiXXDChvZ+SxjQ8T06GCUG81FxPLOzCo5w69yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAB621F000D9;
	Mon, 21 Dec 2026 00:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813313;
	bh=aMCZZyWvaEjmdkdBh6tmVcWAVFXxhPF362aHP/7JqXE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nbHrB6MHd0qcDPIB5IOsBNvVI3O1VsvkveRZtQD0uu4A0BLIiqOr/SLLgLwQXCQRP
	 iYb+XNGL1KmVg4F7+LetBdj7jJMJu+5kav4FZm996ZY94XGAxvQEB5Lb9OR7zTuoEZ
	 suzu/B0VHlq87RQ3Lkkw1gw4JLcSftJ0ZkGmWKODJ82178CfL9M3vtol3Nim/EfmOy
	 YMeYsomhhzuW0uya1+7lV2aXCP/ISy/PU7rr1bOzP5Ibybg+NxDK7as2E/ugcB1J8M
	 2EEj2jCFGxKhoSWz2uv34pDCeT90dKkiBspkLUPhWP2usEXRx9td6yrdwKJmUx5gf2
	 rkBJue2uvc6rQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B0F055E61;
	Mon, 21 Dec 2026 00:35:12 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] phy: samsung-usb2: Add Exynos7420 HSIC support
Date: Mon, 21 Dec 2026 00:35:10 +0000
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQy26EMAxFfwVl3VSJCWQ6q/5H1UUeDqQqMI0BD
 Rrx7/UwXXTZLo9snXvtmyAsGUmcq5souGbK08hQP1Ui9G7sUObILEBBqwGUvPSbJDfQMnZyIQ8
 Sr9s4kTU86ykH6aENqq4TNuAEay4FU74eEW/vD6bFf2CY796fjYJfC2fPjzXhHaEM0zDk+VypA
 D5YtDadnOESTWyjq61T5sSU0MZoPIIRd3ufaZ7Kdtyz6kP29+qrlkoawKbRFpNS+rUbXP585ia
 HfIX/CoGFjXmxLX/EGh1/C/d9/wbee57GfwEAAA==
X-Change-ID: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a
To: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
 conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org
Cc: devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813310; l=2304;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=PvMQqxP/vLf/cToZUqad3bULoy1A/9sMmTW302DESYU=;
 b=NHbFXJ/wdlJSEc76b+LxxSO9QPI+E+Bl9mYm5kbHBQ7xOUTGpvJafadXT+8lv87rDZUyB1DrO
 BVAoNka9MmMDRzlFzHwGzL1bEyAkw4TjEFdJOP9QODYOzeHu4MBW1L9
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Describe the nine PHY inputs and add the power sequence for the
internal modem link. This series builds without the FSYS0 clock
changes. A board using the modem also needs the separate Exynos7
FSYS0 clock series to provide the inputs.

Samsung universal7420 lists the bus and bridge clocks on both host
and PHY nodes in arch/arm64/boot/dts/exynos7420.dtsi. The PHY also
programs the EHCI interface during power-up. Keep these clocks for
the full sequence. The default Exynos7420 CAL implementation releases
host reset before setting up HSIC without a separate reset pulse.
The older Exynos5250 implementation uses a different sequence.

Changes in v3
- Split the PHY from the clocks as requested by Krzysztof Kozlowski.
- Restore host then HSIC and wait 50 us after a failed isolation.
- Exclude VBUS from the internal HSIC link. Keep the clock assignment
  and normal reset sequence unchanged.
- Link to v2: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com

Changes in v2
- Rename the two 60 MHz inputs to free and hsic_phy.
- Select a separate Exynos7420 object and explain the reset sequence
  and shared clock requirements.
- Link to v1: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (2):
      dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC
      phy: samsung-usb2: Add Exynos7420 HSIC support

 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  |  53 ++++++-
 drivers/phy/samsung/Kconfig                        |   5 +
 drivers/phy/samsung/Makefile                       |   1 +
 drivers/phy/samsung/phy-exynos7420-usb2.c          | 158 +++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c             |  85 +++++++++--
 drivers/phy/samsung/phy-samsung-usb2.h             |  15 +-
 6 files changed, 301 insertions(+), 16 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


