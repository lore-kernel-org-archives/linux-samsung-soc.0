Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414248;
	b=FlMKLLyZz3LeOENAOyX5cp+RtnRHmz/T7b45+bYQsEyHZuXV0yx/GBBSOgepIG8rbFI8
	 w63GWwfh2BGR3A4Mh2DT6E9nCXBb9mtoXW7rNdWoJXOwgbHLtG3MEWYvgryMvB/190ZHo
	 kMDaMU7MVtT6QvSCdw5qWjHwwshavdPr9qqFFemSdSgSnpTKHsC+I1tdgTL40r0fvT36p
	 XGKS20rf2IJEHCcv1VQ+qkzVtOUVEcPcqdo8bAVr5uEeRKnT216RnlFZDuWduERcYIBR6
	 Ld2YqB7eFj+cCCixJCv87fADWL66lQpygmVmiEVuak98ulfZmEr+hfjsBevR4gdhpRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1mU0fhPVfpfeJfvwlZF13j4eNdTfOSUun/82+MOLAr0=;
	b=hQtGHGDNCtirIwDKFpuf/dIfmEWTQZRIHDrteF4ISVyNtFDBMfuSandW2UAH0RmN2fUG
	 1WOpbi4/FZTGB7C3OR4gsR8JwCAtaThwjz+6GISkoTEPSGGzhYbsjk0c6Z2AGng4I7Wha
	 ejHsfCnn4RS8eJ7dsWm49pNW0tpwq/liOzRu46V1KqEMOA8CHtRD1hmt3CmAowGP1zDZR
	 FuOSpDXt/0GQaQCh5GHb7kJVwoo1LLmvjoiUUDVyBFawNkuWUBGQVWeT+6FCjGqHGp2r4
	 RWsFnfLoQ/WxhleyHtfbyYYiaiHlZeRgEy20aD9D5ErlDU2Xc33DbojnYi6kLnAhqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N0xyfU8s;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812DE606A324
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 09:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 812DE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N0xyfU8s
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8634b4bb1f7so1327240a34.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 01:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414246; x=1798019046; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1mU0fhPVfpfeJfvwlZF13j4eNdTfOSUun/82+MOLAr0=;
        b=N0xyfU8srwzDEEXpCasz4atSw63u3R2iYr3epdTvq6iOOY5zZsvtGSFsEq8BqvbGie
         Qmd3QzKHusdjnnK6oZ1pWGgUT1Be9KFWjLA+UlImGmEg3+y8SwQONJxJFukp2wyLPx5R
         Zrqez/S6yzeR11GHZVDXKCzCi2PPmoiA9IGOdoFJiExHp+NGa2Udd8HY0AEMBKTFTTPL
         v5vbzNs8uPpDItUfFxKWqwNXbv+nSHO+qRjwxnF32sC8L+q3GLtPm6t5DzO2nkF5qhXo
         biSOU1Q0YQGSdczGZRds4sAaohHLOoHZidxhOe6CenV77kFX0t7D/h+CoVSEqF4RR63n
         SxQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414246; x=1798019046;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1mU0fhPVfpfeJfvwlZF13j4eNdTfOSUun/82+MOLAr0=;
        b=fwAHS4UVhLGxp34Fd0tySrbsHISk17AflB7vL13ZWGBeiCY1lSLje6OwLOP6Dm1bqe
         7dt+1JMhsCa3k7yxgoHEnEZdjytWhm/K/zohCvZGhpOr6sJuv4esTtjuYw9A1sd1mQR3
         N6uWnjpMZb5JbcnSnHapvUkb83poZMaStHQ25MIZWVs7Zzc6JQzWSKRvQGs+5gCvvl0G
         M3kgZ8YpKmzXHwPQktV/Q3hBgn1+bJh8OBCaD3BYRlbQEErtTj1wpMSVX+dQYhWCWvqg
         2YzAzKNymkYIdqfm6FO1FXT3E+pns7dkuad80w4tA+/vPl6h2D+WAUsfjcIpnJNT4aHy
         f9XQ==
X-Forwarded-Encrypted: i=1; AL+hErH2SFxWWc0uR/tGhNUH/HRGjgUdSiyZPp5Mm/SBW34iEp4wEqYt/H9RHGAsuRr4QNe90hOcdkHOMATDKRcZoACDZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0w1eYA8xsQeyq8sebEjt7vFVzisWVunJwfZ9ILeUjLfshiXgf
	CTKB7e9DJ1rlazYtDGIFuqRA5XwWUAQk7eClA7nQDuEhOlcmmeo4hVGahi0997ER9aJ2muwRLNy
	NVun0O+gJi3SNaNayWtW5TwuEZzaT3Ru1gQ==
X-Received: from jacnk24-n2.prod.google.com ([2002:a05:6638:e258:20b0:624:a996:97ae])
 (user=vamshigajjela job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:438b:b0:71b:7f8a:be6a with SMTP id 006d021491bc7-71f65c65669mr1165671eaf.19.1797414246227;
 Wed, 16 Dec 2026 01:44:06 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:43 +0530
In-Reply-To: <20261216094143.440240-1-vamshigajjela@google.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216094143.440240-3-vamshigajjela@google.com>
Subject: [PATCH v3 2/2] spmi: Add SmartDV SPMI controller driver
From: Vamshi Gajjela <vamshigajjela@google.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	google-soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Vamshi Gajjela <vamshigajjela@google.com>
Content-Type: text/plain; charset="UTF-8"

Add support for the SmartDV Technologies MIPI SPMI master controller,
starting with the Google Tensor G5 ("google,lga-spmi") integration.
The controller supports standard MIPI SPMI v1.0 and v2.0 bus commands
(RESET, SLEEP, SHUTDOWN, WAKEUP), register read/write, extended register
read/write, and extended register read/write long transfers.

Per-SoC controller parameters are supplied via of_device_id match data.

Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
---
 MAINTAINERS                 |   1 +
 drivers/spmi/Kconfig        |  11 +
 drivers/spmi/Makefile       |   1 +
 drivers/spmi/spmi-smartdv.c | 517 ++++++++++++++++++++++++++++++++++++
 4 files changed, 530 insertions(+)
 create mode 100644 drivers/spmi/spmi-smartdv.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 68d515a382d0..01742e1b5130 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25249,6 +25249,7 @@ M:	Vamshi Gajjela <vamshigajjela@google.com>
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
+F:	drivers/spmi/spmi-smartdv.c
 
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Steve French <smfrench@gmail.com>
diff --git a/drivers/spmi/Kconfig b/drivers/spmi/Kconfig
index a80cf4047b86..9eb7d313f143 100644
--- a/drivers/spmi/Kconfig
+++ b/drivers/spmi/Kconfig
@@ -54,4 +54,15 @@ config SPMI_MTK_PMIF
 	  This is required for communicating with Mediatek PMICs and
 	  other devices that have the SPMI interface.
 
+config SPMI_SMARTDV
+	tristate "SmartDV Technologies SPMI Controller"
+	depends on ARCH_GOOGLE || COMPILE_TEST
+	depends on HAS_IOMEM
+	help
+	  If you say yes to this option, support will be included for the
+	  SmartDV Technologies MIPI SPMI master controller.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called spmi-smartdv.
+
 endif
diff --git a/drivers/spmi/Makefile b/drivers/spmi/Makefile
index 38ac635645ba..34f6d6487604 100644
--- a/drivers/spmi/Makefile
+++ b/drivers/spmi/Makefile
@@ -8,3 +8,4 @@ obj-$(CONFIG_SPMI_APPLE)	+= spmi-apple-controller.o
 obj-$(CONFIG_SPMI_HISI3670)	+= hisi-spmi-controller.o
 obj-$(CONFIG_SPMI_MSM_PMIC_ARB)	+= spmi-pmic-arb.o
 obj-$(CONFIG_SPMI_MTK_PMIF)	+= spmi-mtk-pmif.o
+obj-$(CONFIG_SPMI_SMARTDV)	+= spmi-smartdv.o
diff --git a/drivers/spmi/spmi-smartdv.c b/drivers/spmi/spmi-smartdv.c
new file mode 100644
index 000000000000..987444bb183c
--- /dev/null
+++ b/drivers/spmi/spmi-smartdv.c
@@ -0,0 +1,517 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SmartDV Technologies SPMI controller driver
+ *
+ * Copyright 2026 Google LLC
+ * Author: Vamshi Gajjela <vamshigajjela@google.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/reset.h>
+#include <linux/spinlock.h>
+#include <linux/spmi.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/units.h>
+
+/* SPMI controller register address offsets */
+#define CONTROL			0x0
+#define IRQ_STATUS		0x8
+#define REQ_COMMAND		0x10
+#define REQ_DATA0		0x14
+#define REQ_DATA1		0x18
+#define REQ_DATA2		0x1c
+#define REQ_DATA3		0x20
+#define REQ_RD_STATUS		0x24
+#define RD_ERR_INDEX		0x28
+
+/* SPMI controller CONTROL register bit fields */
+#define SPMI_CONTROL_MASTER_EN			BIT(0)
+#define SPMI_CONTROL_ARB_ENABLE			BIT(1)
+#define SPMI_CONTROL_MID_MASK			GENMASK(3, 2)
+#define SPMI_CONTROL_VERSION_MASK		GENMASK(5, 4)
+#define SPMI_CONTROL_ARB_RETRY_LIMIT_MASK	GENMASK(13, 6)
+#define SPMI_CONTROL_PRESCALER_MASK		GENMASK(21, 14)
+#define SPMI_CONTROL_RD_LATENCY_MASK		GENMASK(29, 22)
+#define SPMI_CONTROL_ARB_SSC_DELAY_MASK		GENMASK(31, 30)
+
+#define SPMI_CONTROL_VERSION_1_0		0
+#define SPMI_CONTROL_VERSION_2_0		1
+
+/* SPMI irq status bit position */
+#define SPMI_IRQ_REQ_CMD_DONE		BIT(0)
+#define SPMI_IRQ_RSP_NEW_CMD		BIT(1)
+#define SPMI_IRQ_ABORT_MST_CMD		BIT(2)
+#define SPMI_IRQ_READ_DATA_PAR_ERR	BIT(3)
+#define SPMI_IRQ_READ_NO_RESP_ERR	BIT(4)
+#define SPMI_IRQ_CMD_NACK_ERR		BIT(5)
+#define SPMI_IRQ_BUS_TIMEOUT		BIT(6)
+#define SPMI_IRQ_NO_BOM_CMD_PAR_ERR	BIT(7)
+#define SPMI_IRQ_NO_BOM_ADDR_LO_PAR_ERR	BIT(8)
+#define SPMI_IRQ_NO_BOM_WR_DATA_PAR_ERR	BIT(9)
+#define SPMI_IRQ_ARB_REQ_TIMER_TIMEOUT	BIT(10)
+#define SPMI_IRQ_IS_BOM			BIT(11)
+#define SPMI_IRQ_CONNECTED		BIT(12)
+
+#define SPMI_ANY_ERROR_IRQ_FLAG			\
+	(					\
+	SPMI_IRQ_ABORT_MST_CMD |		\
+	SPMI_IRQ_READ_DATA_PAR_ERR |		\
+	SPMI_IRQ_READ_NO_RESP_ERR |		\
+	SPMI_IRQ_CMD_NACK_ERR |			\
+	SPMI_IRQ_BUS_TIMEOUT |			\
+	SPMI_IRQ_NO_BOM_CMD_PAR_ERR |		\
+	SPMI_IRQ_NO_BOM_ADDR_LO_PAR_ERR |	\
+	SPMI_IRQ_NO_BOM_WR_DATA_PAR_ERR		\
+	)
+
+#define SPMI_CLEAR_IRQ_MASK	(SPMI_IRQ_REQ_CMD_DONE | SPMI_ANY_ERROR_IRQ_FLAG)
+
+/* REQ_COMMAND register bit fields */
+#define SPMI_REQ_COMMAND_NEW_CMD		BIT(0)
+#define SPMI_REQ_COMMAND_PRIMARY_ARB		BIT(1)
+#define SPMI_REQ_COMMAND_OPCODE_MASK		GENMASK(6, 2)
+#define SPMI_REQ_COMMAND_ADDR_MASK		GENMASK(10, 7)
+#define SPMI_REQ_COMMAND_BYTE_CNT_MASK		GENMASK(14, 11)
+#define SPMI_REQ_COMMAND_REQ_ADDR_MASK		GENMASK(30, 15)
+
+#define SMARTDV_SPMI_MAX_BYTES		16
+
+/* MIPI SPMI 1.0/2.0 and SmartDV controller SCL frequency limits */
+#define SMARTDV_SPMI_MIN_SCL_FREQ	(32 * HZ_PER_KHZ)
+#define SMARTDV_SPMI_MAX_SCL_FREQ	(26 * HZ_PER_MHZ)
+
+#define REQ_COMMAND_TIMEOUT_MS	10
+#define REQ_COMMAND_TIMEOUT_US	(REQ_COMMAND_TIMEOUT_MS * USEC_PER_MSEC)
+#define REQ_COMMAND_POLL_US	1
+
+enum smartdv_spmi_xfer_type {
+	SMARTDV_SPMI_XFER_CMD = 0,
+	SMARTDV_SPMI_XFER_WRITE = 1,
+	SMARTDV_SPMI_XFER_READ = 2,
+};
+
+/* SmartDV REQ_COMMAND register opcode values (bits [6:2]) */
+enum smartdv_spmi_hc_cmd_op_code {
+	SMARTDV_SPMI_CMD_REG_WRITE = 0,
+	SMARTDV_SPMI_CMD_REG_READ = 1,
+	SMARTDV_SPMI_CMD_EXT_REG_WRITE = 2,
+	SMARTDV_SPMI_CMD_EXT_REG_READ = 3,
+	SMARTDV_SPMI_CMD_EXT_REG_WRITE_L = 4,
+	SMARTDV_SPMI_CMD_EXT_REG_READ_L = 5,
+	SMARTDV_SPMI_CMD_REG_WRITE_0 = 6,
+	SMARTDV_SPMI_CMD_RESET = 10,
+	SMARTDV_SPMI_CMD_SLEEP = 11,
+	SMARTDV_SPMI_CMD_SHUTDOWN = 12,
+	SMARTDV_SPMI_CMD_WAKEUP = 13,
+};
+
+/**
+ * struct smartdv_spmi_config - Per-SoC SmartDV SPMI controller configuration
+ * @spmi_version: MIPI SPMI specification version (0 = v1.0, 1 = v2.0)
+ * @max_scl_freq: Maximum target SPMI SCL frequency in Hz (0 = controller max)
+ */
+struct smartdv_spmi_config {
+	u8	spmi_version;
+	u32	max_scl_freq;
+};
+
+/**
+ * struct smartdv_spmi - SmartDV SPMI driver instance
+ * @dev: Pointer to device structure
+ * @base: Virtual address of the SPMI controller registers
+ * @lock: Spinlock to serialize bus access
+ * @ctrl_reg: Cached base CONTROL register value (without MASTER_EN)
+ */
+struct smartdv_spmi {
+	struct device	*dev;
+	void __iomem	*base;
+	spinlock_t	lock; /* Serialize bus access */
+	u32		ctrl_reg;
+};
+
+static inline u32 smartdv_spmi_readl(struct smartdv_spmi *sdrv, u32 offset)
+{
+	return readl(sdrv->base + offset);
+}
+
+static inline void smartdv_spmi_writel(struct smartdv_spmi *sdrv, u32 offset, u32 val)
+{
+	writel(val, sdrv->base + offset);
+}
+
+static void smartdv_spmi_read_err_status_dump(struct smartdv_spmi *sdrv)
+{
+	dev_dbg(sdrv->dev, "No response frame & parity error: %#x\n",
+		smartdv_spmi_readl(sdrv, REQ_RD_STATUS));
+	dev_dbg(sdrv->dev, "Read data frame error: %#x\n",
+		smartdv_spmi_readl(sdrv, RD_ERR_INDEX));
+}
+
+static void smartdv_spmi_clear_req_data_reg(struct smartdv_spmi *sdrv)
+{
+	smartdv_spmi_writel(sdrv, REQ_DATA0, 0x0);
+	smartdv_spmi_writel(sdrv, REQ_DATA1, 0x0);
+	smartdv_spmi_writel(sdrv, REQ_DATA2, 0x0);
+	smartdv_spmi_writel(sdrv, REQ_DATA3, 0x0);
+}
+
+static int smartdv_spmi_wait_for_done(struct smartdv_spmi *sdrv, u32 *irq_status)
+{
+	int ret;
+
+	/* wait for cmd done status */
+	ret = readl_poll_timeout_atomic(sdrv->base + IRQ_STATUS, *irq_status,
+					(*irq_status & SPMI_IRQ_REQ_CMD_DONE) != 0,
+					REQ_COMMAND_POLL_US, REQ_COMMAND_TIMEOUT_US);
+	/* clear all interrupts */
+	smartdv_spmi_writel(sdrv, IRQ_STATUS, *irq_status);
+
+	return ret;
+}
+
+static int smartdv_spmi_xfer(struct smartdv_spmi *sdrv,
+			     enum smartdv_spmi_xfer_type xfer_type,
+			     u8 opc, u8 sid, u16 saddr, size_t bc)
+{
+	u32 irq_status;
+	u32 cmd = 0;
+	int ret;
+
+	/* program control register, master enable */
+	smartdv_spmi_writel(sdrv, CONTROL, sdrv->ctrl_reg | SPMI_CONTROL_MASTER_EN);
+
+	/* prepare req_command register */
+	cmd |= SPMI_REQ_COMMAND_NEW_CMD;
+	cmd |= SPMI_REQ_COMMAND_PRIMARY_ARB;
+	cmd |= FIELD_PREP(SPMI_REQ_COMMAND_OPCODE_MASK, opc);
+	cmd |= FIELD_PREP(SPMI_REQ_COMMAND_ADDR_MASK, sid);
+
+	if (xfer_type != SMARTDV_SPMI_XFER_CMD) {
+		cmd |= FIELD_PREP(SPMI_REQ_COMMAND_BYTE_CNT_MASK, bc - 1);
+		cmd |= FIELD_PREP(SPMI_REQ_COMMAND_REQ_ADDR_MASK, saddr);
+	}
+
+	/* request new command */
+	smartdv_spmi_writel(sdrv, REQ_COMMAND, cmd);
+
+	ret = smartdv_spmi_wait_for_done(sdrv, &irq_status);
+	if (ret) {
+		dev_err(sdrv->dev,
+			"sid %#x opc %#x addr %#x len %#zx timeout, irq_status: %#x\n",
+			sid, opc, saddr, bc, irq_status);
+		goto out;
+	}
+
+	/* check interrupt status for any error(s) */
+	if (irq_status & SPMI_ANY_ERROR_IRQ_FLAG) {
+		ret = -EIO;
+		dev_err(sdrv->dev,
+			"sid %#x opc %#x addr %#x len %#zx irq_status: %#x\n",
+			sid, opc, saddr, bc, irq_status);
+
+		if (xfer_type == SMARTDV_SPMI_XFER_READ)
+			smartdv_spmi_read_err_status_dump(sdrv);
+	}
+
+out:
+	/* program control register, with master disable */
+	smartdv_spmi_writel(sdrv, CONTROL, sdrv->ctrl_reg);
+
+	if (ret == -ETIMEDOUT)
+		smartdv_spmi_writel(sdrv, IRQ_STATUS, SPMI_CLEAR_IRQ_MASK);
+
+	return ret;
+}
+
+static void smartdv_spmi_read_req_data(struct smartdv_spmi *sdrv, u8 *buf, size_t bc)
+{
+	u32 addr = REQ_DATA0;
+	size_t len;
+	u32 reg;
+
+	while (bc) {
+		len = min(bc, sizeof(reg));
+		reg = smartdv_spmi_readl(sdrv, addr);
+		memcpy(buf, &reg, len);
+		buf += len;
+		bc -= len;
+		addr += sizeof(reg);
+	}
+}
+
+static int smartdv_spmi_read_cmd(struct spmi_controller *ctrl,
+				 u8 opcode, u8 sid, u16 saddr, u8 *buf, size_t bc)
+{
+	struct smartdv_spmi *sdrv = spmi_controller_get_drvdata(ctrl);
+	int ret;
+	u8 opc;
+
+	if (!bc || bc > SMARTDV_SPMI_MAX_BYTES)
+		return -EINVAL;
+
+	switch (opcode) {
+	case SPMI_CMD_READ:
+		opc = SMARTDV_SPMI_CMD_REG_READ;
+		break;
+	case SPMI_CMD_EXT_READ:
+		opc = SMARTDV_SPMI_CMD_EXT_REG_READ;
+		break;
+	case SPMI_CMD_EXT_READL:
+		opc = SMARTDV_SPMI_CMD_EXT_REG_READ_L;
+		break;
+	default:
+		dev_err(&ctrl->dev, "invalid read cmd %#x\n", opcode);
+		return -EINVAL;
+	}
+
+	guard(spinlock_irqsave)(&sdrv->lock);
+
+	/* clear req_data registers by writing zeros */
+	smartdv_spmi_clear_req_data_reg(sdrv);
+
+	/* clear read status and error index registers */
+	smartdv_spmi_writel(sdrv, REQ_RD_STATUS, 0x0);
+	smartdv_spmi_writel(sdrv, RD_ERR_INDEX, 0x0);
+
+	/* initiate transfer on the bus */
+	ret = smartdv_spmi_xfer(sdrv, SMARTDV_SPMI_XFER_READ, opc, sid, saddr, bc);
+	if (!ret)
+		/* read received data */
+		smartdv_spmi_read_req_data(sdrv, buf, bc);
+
+	return ret;
+}
+
+static void smartdv_spmi_write_req_data(struct smartdv_spmi *sdrv, const u8 *buf, size_t bc)
+{
+	u32 addr = REQ_DATA0;
+	size_t len;
+	u32 data;
+
+	while (bc) {
+		data = 0;
+		len = min(bc, sizeof(data));
+		memcpy(&data, buf, len);
+		smartdv_spmi_writel(sdrv, addr, data);
+		buf += len;
+		bc -= len;
+		addr += sizeof(data);
+	}
+}
+
+static int smartdv_spmi_write_cmd(struct spmi_controller *ctrl,
+				  u8 opcode, u8 sid, u16 saddr, const u8 *buf, size_t bc)
+{
+	struct smartdv_spmi *sdrv = spmi_controller_get_drvdata(ctrl);
+	u8 opc;
+
+	if (!bc || bc > SMARTDV_SPMI_MAX_BYTES)
+		return -EINVAL;
+
+	switch (opcode) {
+	case SPMI_CMD_ZERO_WRITE:
+		opc = SMARTDV_SPMI_CMD_REG_WRITE_0;
+		break;
+	case SPMI_CMD_WRITE:
+		opc = SMARTDV_SPMI_CMD_REG_WRITE;
+		break;
+	case SPMI_CMD_EXT_WRITE:
+		opc = SMARTDV_SPMI_CMD_EXT_REG_WRITE;
+		break;
+	case SPMI_CMD_EXT_WRITEL:
+		opc = SMARTDV_SPMI_CMD_EXT_REG_WRITE_L;
+		break;
+	default:
+		dev_err(&ctrl->dev, "invalid write cmd %#x\n", opcode);
+		return -EINVAL;
+	}
+
+	guard(spinlock_irqsave)(&sdrv->lock);
+
+	/* fill data */
+	smartdv_spmi_write_req_data(sdrv, buf, bc);
+
+	/* initiate transfer on the bus */
+	return smartdv_spmi_xfer(sdrv, SMARTDV_SPMI_XFER_WRITE, opc, sid, saddr, bc);
+}
+
+static int smartdv_spmi_cmd(struct spmi_controller *ctrl, u8 opcode, u8 sid)
+{
+	struct smartdv_spmi *sdrv = spmi_controller_get_drvdata(ctrl);
+	u8 opc;
+
+	switch (opcode) {
+	case SPMI_CMD_RESET:
+		opc = SMARTDV_SPMI_CMD_RESET;
+		break;
+	case SPMI_CMD_SLEEP:
+		opc = SMARTDV_SPMI_CMD_SLEEP;
+		break;
+	case SPMI_CMD_SHUTDOWN:
+		opc = SMARTDV_SPMI_CMD_SHUTDOWN;
+		break;
+	case SPMI_CMD_WAKEUP:
+		opc = SMARTDV_SPMI_CMD_WAKEUP;
+		break;
+	default:
+		dev_err(&ctrl->dev, "invalid cmd %#x\n", opcode);
+		return -EINVAL;
+	}
+
+	guard(spinlock_irqsave)(&sdrv->lock);
+
+	/* initiate transfer on the bus */
+	return smartdv_spmi_xfer(sdrv, SMARTDV_SPMI_XFER_CMD, opc, sid, 0, 0);
+}
+
+static int smartdv_spmi_init_clk_reset(struct device *dev, unsigned long *clk_freq)
+{
+	struct reset_control *rst;
+	struct clk *i_clk;
+
+	i_clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(i_clk))
+		return dev_err_probe(dev, PTR_ERR(i_clk), "could not get i_clk\n");
+
+	*clk_freq = clk_get_rate(i_clk);
+	if (!*clk_freq)
+		return dev_err_probe(dev, -EINVAL, "i_clk rate not defined\n");
+
+	rst = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "could not get and deassert reset\n");
+
+	return 0;
+}
+
+static int smartdv_spmi_build_ctrl_reg(struct device *dev,
+				       const struct smartdv_spmi_config *cfg,
+				       unsigned long clk_freq, u32 *ctrl_reg)
+{
+	u32 max_scl = cfg->max_scl_freq ?: SMARTDV_SPMI_MAX_SCL_FREQ;
+	u32 prescaler = 0;
+
+	if (max_scl < SMARTDV_SPMI_MIN_SCL_FREQ || max_scl > SMARTDV_SPMI_MAX_SCL_FREQ)
+		return dev_err_probe(dev, -EINVAL,
+				     "max_scl_freq %u Hz out of range\n", max_scl);
+
+	if (clk_freq < SMARTDV_SPMI_MIN_SCL_FREQ)
+		return dev_err_probe(dev, -EINVAL,
+				     "i_clk rate %lu Hz below minimum SCL %lu Hz\n",
+				     clk_freq, SMARTDV_SPMI_MIN_SCL_FREQ);
+
+	if (clk_freq > max_scl) {
+		u64 div = DIV_ROUND_UP_ULL(clk_freq, 2U * max_scl);
+
+		if (div > FIELD_MAX(SPMI_CONTROL_PRESCALER_MASK))
+			return dev_err_probe(dev, -EINVAL,
+					     "i_clk rate %lu Hz too high for max SCL %u Hz\n",
+					     clk_freq, max_scl);
+		prescaler = div;
+	}
+
+	*ctrl_reg = FIELD_PREP(SPMI_CONTROL_VERSION_MASK, cfg->spmi_version) |
+		    FIELD_PREP(SPMI_CONTROL_PRESCALER_MASK, prescaler);
+
+	return 0;
+}
+
+static void smartdv_spmi_pr_info(struct smartdv_spmi *sdrv, unsigned long clk_freq)
+{
+	u32 prescaler = FIELD_GET(SPMI_CONTROL_PRESCALER_MASK, sdrv->ctrl_reg);
+
+	dev_dbg(sdrv->dev, "clk %lu kHz, scl %lu kHz (ctrl_reg: %#x)\n",
+		clk_freq / HZ_PER_KHZ,
+		clk_freq / ((prescaler ? prescaler * 2UL : 1UL) * HZ_PER_KHZ),
+		sdrv->ctrl_reg);
+}
+
+static int smartdv_spmi_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const struct smartdv_spmi_config *cfg;
+	struct smartdv_spmi *sdrv;
+	struct spmi_controller *ctrl;
+	unsigned long clk_freq;
+	int ret;
+
+	cfg = device_get_match_data(dev);
+	if (!cfg)
+		return -EINVAL;
+
+	ctrl = devm_spmi_controller_alloc(dev, sizeof(*sdrv));
+	if (IS_ERR(ctrl))
+		return PTR_ERR(ctrl);
+
+	sdrv = spmi_controller_get_drvdata(ctrl);
+	sdrv->dev = dev;
+
+	sdrv->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(sdrv->base))
+		return PTR_ERR(sdrv->base);
+
+	ret = smartdv_spmi_init_clk_reset(dev, &clk_freq);
+	if (ret)
+		return ret;
+
+	ret = smartdv_spmi_build_ctrl_reg(dev, cfg, clk_freq, &sdrv->ctrl_reg);
+	if (ret)
+		return ret;
+
+	/* Clear any stale command/error interrupt status bits */
+	smartdv_spmi_writel(sdrv, IRQ_STATUS, SPMI_CLEAR_IRQ_MASK);
+
+	spin_lock_init(&sdrv->lock);
+
+	/* Callbacks */
+	ctrl->cmd = smartdv_spmi_cmd;
+	ctrl->read_cmd = smartdv_spmi_read_cmd;
+	ctrl->write_cmd = smartdv_spmi_write_cmd;
+
+	ret = devm_spmi_controller_add(dev, ctrl);
+	if (ret)
+		return dev_err_probe(dev, ret, "spmi_controller_add failed\n");
+
+	smartdv_spmi_pr_info(sdrv, clk_freq);
+
+	return 0;
+}
+
+static const struct smartdv_spmi_config google_lga_spmi_cfg = {
+	.spmi_version = SPMI_CONTROL_VERSION_2_0,
+	.max_scl_freq = 2400 * HZ_PER_KHZ,
+};
+
+static const struct of_device_id smartdv_spmi_of_match[] = {
+	{ .compatible = "google,lga-spmi", .data = &google_lga_spmi_cfg },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, smartdv_spmi_of_match);
+
+static struct platform_driver smartdv_spmi_platform_driver = {
+	.probe = smartdv_spmi_probe,
+	.driver = {
+		.name = "smartdv-spmi",
+		.of_match_table = smartdv_spmi_of_match,
+	},
+};
+
+module_platform_driver(smartdv_spmi_platform_driver);
+
+MODULE_AUTHOR("Vamshi Gajjela <vamshigajjela@google.com>");
+MODULE_DESCRIPTION("SmartDV Technologies SPMI controller driver");
+MODULE_LICENSE("GPL");
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

