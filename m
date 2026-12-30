Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627397;
	b=HsaTelXTFMvoPDuu5Gh7r+yJBr/fjDNwOD3qj5qCRs0H7rD6M0b5Tx2viUsm3FKkpmKg
	 frweb/36is3usbfEO5tZ/LpGX/YwE2Jr3dJEFejb0JdWR4b6pE208FodP6Pj1oda/B1Ct
	 v57PK9mOWQRsWN4c1yy5zhWYVe0uoDq6561u9Xx5usOizppwv0OGEVhIJIStlSQTlaBSl
	 V9JwxRslEji4T6e8KO7coStA4yYm5n82RFbCUzfLqBo8RXHwFxDgQSZYzL0MAQojur6xH
	 p9YW7jkRai9EaOtQjIUAzYOLggYsRH7jkChtS9iuOScBNEQXX0E7Bdkywg3cmoJwgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
	b=XFag6DUcNJvO6uQ6gcQNzBfj9aRIM8gr6F4giDPFEx7g7atZHCRAmTthUD0XrdCE/cAO
	 w8fXwmpyG1aR2VrnD8XlqlAinYc+IXrCzhVUWuuAfc7Zo/2k6uQGeDpmDUAt1MD5bOHq2
	 ugaXJ02Cp0wcdFZSCK9vqxOUPgNZvlGgBcUtZAj8DLQ5VJ/+NS12V2MLY95f99gZb9Mu/
	 zz+HE+brz1NipY/XmgXpPD0fRPDcdtc4fMPyiHsg7rYhVBh63CrJpga/BB0HFWrNKKu3e
	 ApgiF6L4lx2NGdM+szIrRlitKi2sZKaw7yh13HEujWoAK/eV0H1yq8w1kZVN3cBC8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JPzTcEh2;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C045606A682
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 10:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C045606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JPzTcEh2
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5235be7be9so809830566b.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 02:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627395; x=1799232195; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
        b=JPzTcEh2etFozDZv2nvBeH3AGx5KnuadKVEvYKHnL4C4oQ8i4SLKUDcuP7OIkj60bP
         a8Sddv2IRe5CO/aeDx0wor6PbNBZ5yfRTupwEvup7NR6ein45VDOnXnAgcCaQvW70lWe
         9El52YzCoE3Rw20wEmS0iyF5jWipGcHxqB3OP6bizPn7T6erHFgI896yQQac4aZtDk5R
         Fz1XBZr93bdwSMK9zhp4/Uo711YoHgHFcn/p35qvuSPH47Bpq6AC05xWSBpZkY2N0r5Q
         Jq6UQl7tOpByI0zlOtYsz/lC3J9D4igWn3V/9FQ+MfomkwptY+53R6HMJ/pZicvik+DK
         XDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627395; x=1799232195;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
        b=pbrhYQJxPE7MYEpIb01BEOImD/88Uk+KF2BwdSdHyZG2Sx11BAjJjm6Q7VxcYWixFN
         oNkjB0OGHkwHOzijum5CZCc6uuKkROICxkNw5emLJLcyawcNskaaD2gc8heLo3HfmMQX
         QFOf8L2Qh7FS4lWxBsu17iYe6CfRm7ntBEidScUNHLoCdxvp/W3kve0D0BUoZeKJR4f8
         40lAjccZJd5egx45tr6k7buOGughF5JzCvSulHAcvIpC+YUmXp9Ev8KC43MYFjDqQ4bE
         XoxVqGS6MUIA6cNIN4dJlBm/i8oUI4atA0eaqKZgSF0VHU8srIoy5c/Ux1R0JIiEHtkR
         5WrQ==
X-Forwarded-Encrypted: i=1; AL+hErFIGP6LesZ8bfZ/M5A7ASseBVMGAmrCs8JkDwUY2L1ZgbjHSs/V2v1RTtTR19NpMtKEjs9y0Y5AAcejfoGdczfccg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6oEINqgpgjEnqBIdy39NKcGGRwY+yNN7I0PTcf0RycpavG37q
	xWY8Xf5nqwksP8yreAX+PiWubaOtaQFK12/MkH1KVTfMcwHpqjUM8elr2JRqmLz6/ZM=
X-Gm-Gg: AZFdTZd/NGsrgtVIZMgcXkhWa+VE/La/XZRyeJaEzICl1tZF3gGpu8erRt+HoOG+JJv
	B0AzxY6tspN5rzmft9XtUFrJhE3reR0J+Gl+1xEjma0ZWclmjlfAHd1a4yW8kK8KaNfz9OxBKFv
	9EfJX+blNUkl20tev+vFdjvLp+0kpyaXpPTHJ5kxT4PBwmDb+O5L/p6rPxI9cYva3Csq8RI1i85
	hvut3+5xvcfRLO9Pa68NQ2QBPie/ztBSIzVndAPQ4YyCKTQk6i5XcG/YXK/8fRRNlgbYRNA0kK4
	DeqZuCgVJlR7x+4AzXUIPUFGJP3UsiDc0QNyLyR3Y3QZt9Mm0nZ4NSy/ZwABrlASXBqisbnPl8H
	TmZZajDOtdwp07xXrcHY5dtS+5dqIvLLMvTsYNFO+ITXbNrrRhxWZA7hbknT86dPLpsDwiZKrOr
	6f1JQ221YU0O4MyKdAIoGFJZcnuXmxIuSqjIxtEfbAnF1jKv3qdH3uJynV7CWHFGiIep/bNuXZy
	M1mENS4gt7vGM5mPYs3sLLQ/QLzC9AO8TLq8kMU1Mfi9sYM52NeUrOfXK1s6I4K/agvyS7k9jAr
	sf7DyxGLuWqV8eIeDRm0JCboRp0dsrwvym5PDT/uIUBGy6+S2lzDMEDw6+csI9oxiI/4UZVUWWU
	LTynJ0p+EwkhFJ7pYd0NcV/ZvN6TjBa8T6kDqwJY=
X-Received: by 2002:a17:906:730e:b0:c56:7aa7:b4ba with SMTP id a640c23a62f3a-c59ea5fda49mr1353039366b.6.1798627394965;
        Wed, 30 Dec 2026 02:43:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 00/15] scsi: ufs: add Tensor G5 (Laguna) UFS support
Date: Wed, 30 Dec 2026 10:43:05 +0000
Message-Id: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIADrgNGsC/02Py27DIBBFf8ViXSoGBpN61f+osuAxJEiJScGx2
 kb+91LcRTYj3ZHmzLkPVqkkqmwaHqzQmmrKcwvyZWD+bOcT8RRaZlLIEdrg7mJ/qPB7rNzLqLx
 SAoKSrB3cCsX01WEfxz0X+rw35rIvmbOVuM/Xa1qmwaB0XrsIHmRAbw9jIBVQx8ZEYw6glAxBI
 3t2aWrdRCrucLfIhXj/y98woiATQEQzrZL9SZxTXXL57gVX6Bb/hPG5ywpcNKIARA0iaP1+SbM
 t+TWXEztu2/YLpaEJmCoBAAA=
X-Change-ID: 20261202-blazer-ufs-c2f3c3301d32
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, Konstantin Vyshetsky <vkon@google.com>, 
 Bart Van Assche <bvanassche@google.com>
X-Mailer: b4 0.15.2

Add DT bindings, UFS core quirks and MCQ helpers, and a DesignWare UFS
glue driver for the UFS 4.0 host controller on Google Tensor G5 (Laguna
/ Pixel 10 family).

Overview:
- Patches 1-2: extend ufs-common.yaml for per-queue interrupts and add
  the google,lga-ufs binding.
- Patch 3: fix UFSHCD_QUIRK_MCQ_BROKEN_INTR to also mask IAGES on the
  main interrupt line.
- Patches 4-9: export MCQ IAG helpers, widen hba->quirks to 64 bits, add
  quirks for IID=1, AH8/DME serialization, and AH8/SQ-abort, and add an
  mcq_set_irq_state() variant op for host-managed MCQ IRQ teardown.
- Patch 10: export and parameterize ufshcd_dwc_connection_setup().
- Patches 11-15: add the ufs-dwc-google glue driver, Auto-Hibern8,
  runtime PM, 16 per-queue wired MCQ IAG interrupts, and AH8 controller
  power gating (with M-PHY power gating left disabled).

The companion arm64 DTS patches (lga.dtsi and lga-pixel-common.dtsi) are
split into a separate series because they depend on unsubmitted Tensor
G5 platform patches (power domains, clocks, interrupt aggregators,
pinctrl, and PMIC).

Prerequisites:
- "scsi: ufs: core: fix four clock, MCQ abort, and EH bugs"
  (change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v2). This series
  is stacked on it to avoid merge conflicts in ufshcd_mcq_sqe_search()
  (Patch 8) and because Patch 6 (UFSHCD_QUIRK_SET_IID_TO_ONE) builds on
  and functionally needs patch 3 of that series (lrbp->iid in REG_SQCTI)
  on the abort path.

Testing:
- Boot-tested on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer) with the
  companion DTS patches.
- Verified with checkpatch.pl --strict, W=1 builds, C=2 sparse, and
  dt_binding_check.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Collect Reviewed-by tags on patches 1 (Krzysztof) and 3, 4, and 15
  (Bart)
- Patches 1, 5: move per-patch Cc trailers below --- (Krzysztof)
- Patch 2: constrain limit-hs-gear (maximum 5) and limit-gear-rate
  (rate-b) in google,lga-ufs.yaml
- Patch 6: add Co-developed-by/Signed-off-by for Konstantin Vyshetsky
  and drop redundant parentheses in ufshcd_upiu_iid() (Bart)
- Patch 7: credit Bart Van Assche as author and rebase onto the updated
  prerequisite series (Bart)
- Patch 8: hold ahit_mutex across disabling HCE in ufshcd_hba_stop(),
  set ahit_skip_restore before unlocking, clear it unconditionally in
  __ufshcd_configure_auto_hibern8(), rebase onto updated
  ufshcd_mcq_sqe_search(), and Cc Konstantin (Bart, Sashiko)
- Patch 9: document concurrent core calls to mcq_set_irq_state() so
  host drivers serialize them (Sashiko)
- Patch 11: honor lanes_per_direction and DT gear limits via
  ufshcd_parse_gear_limits() capped at UFS_HS_G5, and warn once on
  Rate A (Bart)
- Patch 12: honor ahit_skip_restore in ufs_dwc_google_ah8_unpause() and
  move link-startup unpause after REG_BUSTHRTL (Sashiko)
- Patch 13: keep aux clock enabled on resume failure so error recovery
  cannot enable the shared IRQ while aux is gated (Sashiko)
- Patch 14: register a CPU hotplug online callback to restore per-queue
  IRQ affinity across system suspend and CPU hotplug (Sashiko)
- Link to v1: https://patch.msgid.link/20261226-blazer-ufs-v1-0-b40144510d55@linaro.org

---
André Draszik (14):
      scsi: ufs: dt-bindings: allow multiple interrupts
      scsi: ufs: dt-bindings: add google,lga-ufs
      scsi: ufs: core: mask MCQ IAG interrupt with quirk
      scsi: ufs: core: export MCQ IAG register helpers
      scsi: ufs: core: allow more host quirks
      scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
      scsi: ufs: core: add mcq_set_irq_state variant op
      scsi: ufs: dwc: export CPort connection setup
      scsi: ufs: dwc-google: add Tensor G5 glue driver
      scsi: ufs: dwc-google: enable Auto-Hibern8
      scsi: ufs: dwc-google: enable runtime PM
      scsi: ufs: dwc-google: enable per-queue MCQ IRQs
      scsi: ufs: dwc-google: enable AH8 controller power gating

Bart Van Assche (1):
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME

 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml   |    3 +
 .../devicetree/bindings/ufs/cdns,ufshc.yaml        |    3 +
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    |  187 ++++
 .../devicetree/bindings/ufs/hisilicon,ufs.yaml     |    3 +
 .../devicetree/bindings/ufs/mediatek,ufs.yaml      |    3 +
 .../devicetree/bindings/ufs/qcom,ufs-common.yaml   |    3 +
 .../devicetree/bindings/ufs/renesas,ufs.yaml       |    3 +
 .../bindings/ufs/rockchip,rk3576-ufshc.yaml        |    3 +
 .../bindings/ufs/samsung,exynos-ufs.yaml           |    3 +
 .../devicetree/bindings/ufs/snps,tc-dwc-g210.yaml  |    3 +
 .../devicetree/bindings/ufs/sprd,ums9620-ufs.yaml  |    3 +
 .../devicetree/bindings/ufs/ufs-common.yaml        |    6 +-
 MAINTAINERS                                        |    2 +
 drivers/ufs/core/ufs-mcq.c                         |   80 +-
 drivers/ufs/core/ufshcd-priv.h                     |   14 +-
 drivers/ufs/core/ufshcd.c                          |  105 +-
 drivers/ufs/host/Kconfig                           |   12 +
 drivers/ufs/host/Makefile                          |    1 +
 drivers/ufs/host/ufs-dwc-google.c                  | 1013 ++++++++++++++++++++
 drivers/ufs/host/ufs-exynos.h                      |    2 +-
 drivers/ufs/host/ufs-qcom.h                        |    2 +-
 drivers/ufs/host/ufshcd-dwc.c                      |   54 +-
 drivers/ufs/host/ufshcd-dwc.h                      |    1 +
 drivers/ufs/host/ufshci-dwc.h                      |    5 +
 include/ufs/ufshcd.h                               |  117 ++-
 include/ufs/ufshci.h                               |    6 +
 26 files changed, 1547 insertions(+), 90 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-blazer-ufs-c2f3c3301d32
prerequisite-change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v2
prerequisite-patch-id: cad50be1b524e5b6f5c3c198529da03e76d0522d
prerequisite-patch-id: 2ba70c7bf343eeee412c0df0263b03d7ba40bbce
prerequisite-patch-id: 9e1161e69a84ce54a58cb3b101644ea2ef346d88
prerequisite-patch-id: f4c19b9ae374bfa88d58fca0d5657c9fdfd14f9d

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

