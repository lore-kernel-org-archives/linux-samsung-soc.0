Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681969;
	b=vPydBo+4dnVZJE/UwVm6D0/zE3Gs+N6LNgVwnKKnU5qFWi3HMEqF1z2bqM26pgA6fyuo
	 gphAxayG7Ky5bOaCgsvjx0jdk5lcyhUewjV7JUtFHMxSEgqX46TFvLvYyL44VC1ziKxdP
	 O453WDkKhUhXZ4+1iksw48EoR3MiQ785X4dhyQGXu+inQfYWs09I7MVlHdrIGTnc6SmBC
	 c0ecx6RsnX69OgFNpFrmY5lt1Nb5Qi97nYSxbaQdzJ9TtY0ppd9jCi0psCxJv2SJ8qIDZ
	 cPaK3Tv8YC1QEwEHODseVWpWn5XZkEIsZ5PqmSCD90w7TScey/ycWMh3sXS545xccNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
	b=jEOjZh0UWVWhyNRBiGnXf4do44ViwJY7sRmUYaQaZAe1p9LPhLht1CaULJct7mb5XMYh
	 3d8Qphl46RIsZmJgG56n5ftDgww9l/b9+WYud+BsHnf/Ibu+rbG0CdfYiXKRxD/ytu1Pt
	 A12LkXEfIoeOkdcdCtEO0g2CUvFcLto6uomNdTmfP2w1bzqZZ0tViqFDJ4hqMGlm4MBKr
	 yyblXvmCve3FY5JapZWG5ukw2mQp/wMlnF4AGcMZMB+oU+CADbG6Vswdjs2LW7ly8fXoq
	 AhiFiFKejndYo0H5R9R6mfQERIXLEsu8SbA34uJ+k3GtZ4U6Pxrg9m40SVdeusH3H7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kSq5cJ+f;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B18B606A330
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 22:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B18B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kSq5cJ+f
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso375542eec.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 14:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681968; x=1797286768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=kSq5cJ+fLdzUVYWjyawzUQVVnn+nXjRyT8I8qnrjBO3guyJAovBKvF0UbBgDAUTEsX
         OObI5cogu4wXbwa3MYXkc3nfPRT5qqYHOiibECj7IDE14FTovAMcbdyYGuVphvMb0cYA
         UJGYtW/drEW1SYT2OWfUTDEsN4AFv5fmEuXiA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681968; x=1797286768;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=xim5rQLCuzPs2VVIGciqUmzLRowGxZ2Khuby1XBXfbFNZwbqUH6GleQsbXAmsaPLuD
         Wv+rpzyDd+CQdPno4vKssACZA255OAo6kc/RwaXZ1df5OG4VYHI4QMT7M+mA9IsxtmoD
         K2lqV9TWUNilvg6xEwqkWCTkjGQAkP9CM+jA0A8/ci4iv9b/o092D4j00+h/ZIAKW/FM
         JMyHAaHQlQnbbih346K3x22FHXlH4FCdhJ2X388Sc2GnyRkoX23k9NlStO0toTf6QABh
         Fsnr2JTA4SXnSkxE2Cn3l+ZsebTQtS6HYoGDwmyHCxxwtQCsYdeHlrXX9rhnBucJbhSo
         ca7g==
X-Forwarded-Encrypted: i=1; AL+hErFrFJcsK8T0K65usrubvJDzFQOvpqf+Hw6XesK5KlZJuhXP+ZQT6HvZScZE32+kiugvrqezhmp6rbcSu0ou3dhJlw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeXhEsxblL0P3O8tI+yk0NMxpWZg6A3bqpqcFX6V6OF7ujZV+4
	iB/0R8rz6Dl1GUddE2K6cWj6dvo6l0QxX33CAzbH6NvEmH9z8sp31u4pQeYHHdUQJQ==
X-Gm-Gg: AZFdTZclsWXK9uzTE6qPLse47u4lV4oeIq9dfXmO2NnCFlPS8We6dlDcxEjpJU+osp7
	pPWRUrEdNZ6hDpfkgi5Ca9QzPEm7Kn7RrFFn21DjqUcEF+mhRai1WGtdYnJkXBZLDMZWv7hNZPe
	b7CN/C0g5wOB5sppIM86VYO7o2J3Ym/TVExYJ61MQRH4BBmJmuO4BmZj9H0t27ll8Pd7rswiu4c
	8Lb8XOnsxo/z5cvyPw/tBAvcqeSnBoJYL4Nc2cpsR1UApp5eZT+IvFs4QjQ52pPPdu7whJPE15I
	G+aYCnIQa+2lpPxPJJWhQV3XK3w+Hb50BvC5h2VIuVR9NwOwJVihgr+dyUap5iZIpNgarkES5EA
	gPmEj3M07c3jhVteVw7gJ8QPAz5i8NcYqfHDLAucNKkfI404jYd9sdE7pvU/7tNU04EwGqlkCHw
	iJeZPxUlFX1E/p2c0UYbdP6XsUQS8B3GsVypfv41ey9JzKcDEibm3PVf/5al9DsP+fXbe8iK/HU
	CmKgPSSrJE1q8rCidl3EGyvvSPNbUqv2tQHduiB0JX+neeP51lds3p7II55Xqihbt4NGQXmfbaS
	PwF5pRtTiQTgCPj+WUDk6booXsKV01TToFL3SKBQzJBid9bdGihmWg2rgmsYkBsw50CV0ka3mUq
	FNPwkfwIT4LW8huc=
X-Received: by 2002:a05:7300:d20b:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389abe1baf3mr788847eec.13.1796681967740;
        Mon, 07 Dec 2026 14:19:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:26 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	Douglas Anderson <dianders@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Mon,  7 Dec 2026 14:17:55 -0800
Message-ID: <20261207221902.1761867-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The goal of this series is to land support for the goog-mba (MailBox
Array) IP block that's present in Pixel 10 phones.

As can be seen in the device-tree bindings for the goog-mba IP block,
the mailbox IP block in Pixel 10 phones is fairly sophisticated.
Notably:
* It has hardware features that support queuing, meaning that more
  than one mailbox message can be pending at a time.
* The "channels" in a given mailbox array aren't homogeneous. Each
  "channel" in the mailbox array can have a different amount of memory
  for messages. Really, the "channels" in a mailbox are considered to
  be full single-channel mailboxes and a grouping of mailboxes is
  considered a "mailbox array" (hence the IP block being named "mba").

In order to cleanly support `goog-mba`, improvements are made to the
mailbox core to allow `#mbox-cells = <0>` without a custom xlate and
to allow mailbox drivers that have more than one sub-node (`fwnode`).
For TX queue mode, as suggested in v1 review, `goog-mba` exposes each
hardware queue slot as a virtual mailbox channel rather than adding
queueing support to the mailbox core.

This is a fairly big rewrite from the downstream MBA driver shipping
on Pixel 10 phones, which jumped through some awkward hoops because of
the way it got queuing to work. It has been tested on a Pixel 10 Pro
XL (Mustang) together with work-in-progress Laguna CPM, pinctrl, PCIe,
and RTC drivers.

Links to previous versions:
v1: https://lore.kernel.org/r/20260714222338.2965707-1-dianders@chromium.org/
v2: https://lore.kernel.org/r/20261023235408.3063350-1-dianders@chromium.org/

Changes in v3:
- Update #mbox-cells = <0> patch desc (Jassi)
- Add comment to fw_mbox_index_xlate (Jassi)
- Use core.yaml# instead of base.yaml# for $schema (Sashiko).
- Use 4-space indentation in the example DTS (Sashiko).
- Require both Host and Global reg entries for google,lga-mailbox-array
  and drop "(if they exist)" / "(not present on newer IP blocks)"
  wording (Krzysztof).
- Document the 0x1000-byte stride between mailbox sub-nodes and how
  each offset maps to its index in the global registers (Jassi).
- Expand the example to show a mailbox array with sparse slots and
  mixed queued, non-queued, and doorbell-only mailboxes (Krzysztof).
- Enforce that google,mba-queue-mode requires exactly one of non-zero
  google,rx-payload-words or google,tx-payload-words, and set minimum: 1
  for google,tx-payload-words.
- Move the binding's MAINTAINERS entry into this patch.
- Fix typos in queued RX/TX descriptions ("fixed-size" and
  "fixed-sized payload" -> "fixed-size payload").
- Add ARCH_GOOGLE || COMPILE_TEST, OF, and HAS_IOMEM dependencies in
  Kconfig (Jassi).
- Change payload_words from u8 to u16 in goog_mba_{tx,rx}_msg so 256
  words does not truncate to 0 (Jassi), and cap hardware-reported
  buffer size at 256 words.
- Add top-level kernel-doc headers for structs in goog-mba-message.h
  (Jassi) and goog-mba-priv.h, and fix stale/minor member and section
  comments in goog-mba-priv.h.
- Fix TRACE_INCLUDE_PATH to ../../drivers/mailbox and trace RX before
  advancing rx_idx (Jassi).
- Guard memcpy() in payload tracepoints so zero-payload transfers do
  not call memcpy(..., NULL, 0).
- Remove unused headers/macros, add direct includes, drop double blank
  line, use unsigned loop counters, and rename platform_driver to
  goog_mba_driver (Jassi).
- Use BIT() for SET_HOST_IRQ and CLIENT_IRQ_STATUS_* definitions and
  devm_mutex_init() for startup_lock.
- Validate payload pointer when payload_words > 0 (Jassi).
- Reject init flag outside queue mode and check RX-only queued TX
  before payload size in goog_mba_send_data().
- Write TX queue init messages at index 0 (resetting tx_idx before
  writing rather than only afterward) and reject overlapping init or
  regular TX sends while an init or prior TX message is in flight.
- Add a reset_queue output flag to struct goog_mba_rx_msg so queue-mode
  clients can reset rx_idx to 0 on a remote reset message.
- Only enable ACK_INT (and ENABLE_HOST_AUTO_ACK) on TX-only queued
  mailboxes and MSG_INT on RX-only queued mailboxes (Jassi).
- Mask CLIENT_IRQ_STATUS reads to enabled direction bits and bound the
  queued RX drain loop to one hardware queue per IRQ in goog_mba_isr().
- Use spinlock_irqsave in goog_mba_handle_tx_interrupt() (safe under
  threadirqs), pop completed tx_fifo entries into a staging array under
  the same lock acquisition that updates outstanding_msgs, and keep
  software outstanding_msgs unchanged if hardware reports a larger
  count.
- Track active channels in a bitmap to reject late sends during
  shutdown, clear freed channels from tx_fifo, synchronize_irq() if
  other channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- On startup (0 -> 1 active channels), fail with -EBUSY if hardware
  still reports outstanding TX messages, reset tx_fifo/tx_idx/rx_idx
  locklessly while the IRQ is disabled, clear stale ACK_INT without
  touching MSG_INT, and write CLIENT_IRQ_CONFIG.
- Derive global register index from the untranslated child reg offset
  divided by CLIENT_REG_STRIDE instead of masking the physical address
  with magic constants (Jassi), fixing non-128 KiB aligned MBA
  instances and checking #address-cells, alignment, child register
  window size, and global region bounds.
- Drop optional-global CLIENT_NUM_MSG_REG fallback to match the updated
  DT binding (Krzysztof) and map the global resource once (Jassi).
- Move IRQ setup/request after buffer/lock initialization and right
  before registering the mailbox controller (Jassi).
- Move the DT binding's MAINTAINERS entry into the bindings patch.

Changes in v2:
- Rename binding file to google,lga-mailbox-array.yaml.
- Drop generic "google,mailbox-array" fallback compatible.
- Add "google,tx-payload-words" property for queue-mode TX message size.
- Remove unused labels in DT example.
- Drop "dt-bindings: mailbox: Don't require #mbox-cells to be 1"
  (handled by deleting old mailbox.txt and updating dt-schema).
- Drop "mailbox: Simplify circular queue math with mod arithmetic" and
  "mailbox: Add support for mailbox controllers that can queue".
- Expose a mailbox channel per TX queue slot instead of adding
  `has_queue` to the mailbox core.
- For queue mode, read `google,tx-payload-words` from DT instead of
  detecting TX payload size on the first transfer.
- Match "google,lga-mailbox-array" instead of "google,mailbox-array".
- Move MAINTAINERS entries under GOOGLE TENSOR SoC SUPPORT.
- Use guard(spinlock_irqsave) and scoped_guard(spinlock).

Douglas Anderson (4):
  mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
  mailbox: Find a matching mailbox by fwnode rather than device
  dt-bindings: mailbox: goog-mba: Add goog-mba mailbox bindings
  mailbox: goog-mba: Introduce the goog-mba mailbox driver

 .../mailbox/google,lga-mailbox-array.yaml     | 269 ++++++
 MAINTAINERS                                   |   3 +
 drivers/mailbox/Kconfig                       |  11 +
 drivers/mailbox/Makefile                      |   2 +
 drivers/mailbox/goog-mba-priv.h               | 171 ++++
 drivers/mailbox/goog-mba-trace.h              | 187 ++++
 drivers/mailbox/goog-mba.c                    | 796 ++++++++++++++++++
 drivers/mailbox/mailbox.c                     |  20 +-
 include/linux/mailbox/goog-mba-message.h      |  65 ++
 include/linux/mailbox_controller.h            |   4 +
 10 files changed, 1526 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 drivers/mailbox/goog-mba-priv.h
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

-- 
2.56.1.987.g2ec0ab4260-goog

