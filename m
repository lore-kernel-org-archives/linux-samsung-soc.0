Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681977;
	b=RpZETc+bUXR2ANswYlNMYGDokX85PekCosFdeG04ZcIu1dNswiVR8SqzP+/bBxyCNCU7
	 hhj7xbTLrLmiIp4E/H1Q0LfAINf/3yuDEOlp8jtKaULalhboDz4BVchrRWlbyeOnoiSwf
	 j1kYjzzWDKh1MK6O3Ia0+IAKvpi+CHvrxQ/zWodjE3c35cOesE9pLuFJolYBZyid0/mrJ
	 urjxLIL8jmjXXq7hwknd5EpL4PLRRBDbTqNHX9pQXeY2iY15kFLOqpPxdehGvNXuVIaQP
	 VcYsYPZtL0zeaprjxVMc6kQ3SCQqUjTS+c2aXchrBXPPY2HO4y1GXyM+sDO4gHCyUBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hPp5/mV93eMtrLxDTmEZMHOCqQhnftEA0Rl6k4ay0Lw=;
	b=wY9WJb9SIpHdb1d1UQyYMHLXJS3jkx1kScuy30TWsh3adx4UtwATSQRShuVH2JMyeJ0y
	 FlHSPW1IzFo7nvR1IcA3QXbcV6W44MpXnTGn34/6ySWxFzUPdgkydwopxZne+4M8xk2a7
	 txkvJVJrHqU8yOTQACc3Tn01emNAlR+kahqd20l7HFvKpeNX/jqF0NnWp/Q84I3Jf/dlo
	 i/nE04YXvaydZTxURXTvS0emzivwYX8YG+4IdMlorPcZTRYHNV7DNP16vYfBt7LncbKjN
	 MgTAzbsyOXchdfrLicTJmgJE/rjdiAPtSXY3/mkX/psoUDsdmrZ9QQl1itjuB358+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RQnUym5V;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333B9606A681
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 22:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333B9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RQnUym5V
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387609bc451so284335eec.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 14:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681975; x=1797286775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hPp5/mV93eMtrLxDTmEZMHOCqQhnftEA0Rl6k4ay0Lw=;
        b=RQnUym5Vpp1yvG23KH4YnGAMRzHl9gAMnAjch8IZ1eK4gLVIzIh8y1nytyZlYEBTWM
         HSYEgym31jW7OjgP0yuIJ0JD/Oa8K3zSNpcBhr97mkJJhCqy/SfGNFbjXdu8KreuCiDB
         XcrBFOn/qrSrIprGMDs140sWKDrWjIZKG+hcc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681975; x=1797286775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hPp5/mV93eMtrLxDTmEZMHOCqQhnftEA0Rl6k4ay0Lw=;
        b=M/aSertWMHj95XfHjUIrrFY1QFEivslRZ03gStIHNyRsQYOAss3vdZ+6+I6LSKARDJ
         z799+yIN4mjwSUrSbjpxuIeBuD5+r7122ISWeybfEpUX8u0XyJcHW+vSXeNeVJFM7zL5
         bNoyrmQlajtE3vTB/aORCL1hiQ150UcBqjoArDm/qwwuIb6JaiCXzDIPetEbWVpMpClu
         Nizb6wfaNMMmXzr1daOZ1xhXrp+BcG236csRPdTPrN1HdkTkfXo/ZM46qSXxN82xyOju
         1H5wbHLgeNc7KGbCIGgr9krxeIMSHzO33OqgtrA3y578C1miQDpHKZaMK3tsL71UGXY1
         L8lQ==
X-Forwarded-Encrypted: i=1; AL+hErFoiUlm2mST/1c9yML+Y55OVKnEFfmVVgs0MQmkSrOYOKTVTVS7uQjUwdZlTcTPH/VxOTsRddSlRzc1I5dqmqU9yg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEI4fc+j5Fg28v/zECKiPXjktWiFQK9wY28makeDqldYYJlrX46
	1oFHVjjQ/R2rRcfsihJnqUtwqjWy6r2sJupX7MkEWy/hiBBUzYvJ+EqsspMT495ybA==
X-Gm-Gg: AZFdTZfNE8kHi2C6bTtuD3qljqRqGo2Q6ckKN0izzCm/S3ncrtJGvvWxwW/m/dIc8Cx
	0Y/I7TS+AGu/3mGtbAmUNpVb2BfFx/s+bgS+wm0YNj6d5V4E7CUeas7EFd01Bh7WdiJQ8XvS2O/
	Cwa8k8Y4+ZOAzmg9LvraOS0m50kKEYWqMk9r/XXon10qvqawLViwnKA7ElAaK5LE5sa7iDR/1Mk
	bFrE3JdzoxyyxCwh6AhieCezAaHOPQyuJ+72uriKZ7QJC83vwM54X3MQkmJSfElGYNPQM/K6XJl
	iqo5ukHcdGA8S4WvGP46UpaeVu+4jpIFuuN6hXbS6C6BXLCbIh3axXQIz21WwIoEDYw8EbKQE3h
	FtiaDoPxg+HcwA1QQbOrNZINt0x9g86hWs+/gGjmC8vw9ss3e+8f8nsrEdzGiuKLppNYgqP/u8I
	/CqYkfMt2EXdLx5JGYosiUQKQxYa0eA2ocaeGbaA9zdDfKc+En5jSXow+cxFdx0JbsAWPsRuy/5
	RBfQBoPapto9YyY0i234LNrm9ryOBPgkuzPJEosxDJRyDU/V5lRi8k/jYuabFxYb83mSEvuJMLT
	eFyE8hEHf5JogRYjVlEPC9bkgWtzbucVTEeOJZjBB0JupCOtj6DFCiDT5vVxQ2xvRNoLtFHfOnD
	ocK8deRpTehHp9w==
X-Received: by 2002:a05:7301:1c9b:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389ac0d5c05mr822695eec.27.1796681975279;
        Mon, 07 Dec 2026 14:19:35 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:34 -0800 (PST)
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
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba mailbox bindings
Date: Mon,  7 Dec 2026 14:17:58 -0800
Message-ID: <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>
References: <20261207221902.1761867-1-dianders@chromium.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Introduce bindings for the MailBox Array IP block present in Laguna
SoCs (AKA "lga", AKA "Google Tensor G5").

Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

Changes in v3:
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

Changes in v2:
- Rename binding file to google,lga-mailbox-array.yaml.
- Drop generic "google,mailbox-array" fallback compatible.
- Add "google,tx-payload-words" property for queue-mode TX message size.
- Remove unused labels in DT example.

 .../mailbox/google,lga-mailbox-array.yaml     | 269 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 270 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
new file mode 100644
index 000000000000..2d91c34e93af
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
@@ -0,0 +1,269 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright 2025 Google LLC
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/google,lga-mailbox-array.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google MailBox Array
+
+maintainers:
+  - Douglas Anderson <dianders@chromium.org>
+
+description: |
+  The Google MailBox Array (MBA) is an IP block in Google-designed SoCs
+  starting in Laguna (AKA "lga", AKA Google Tensor G5). In a typical SoC
+  that includes this IP block, there are a number of instances of the MBA
+  controller with each instance having slightly different hardware
+  parameters and intended for communication with a different remote
+  processor.
+
+  An MBA instance has a "host" that is defined as the processor "providing"
+  a "service". This is typically not the main Application Processor (AP) but
+  is instead some specialized co-processor in the SoC like the Central Power
+  Manager (CPM). A processor (like the AP) talking to the "host" of the MBA
+  is a "client" of the MBA. A given MBA instance only ever has one host, but
+  it may have several clients. For instance, the CPM (an MBA "host") may need
+  to send/receive mailbox messages not just from the AP but from other
+  processors in the SoC and each of these other processors can be "clients"
+  of the same MBA.
+
+  The "host" of an MBA instance has full access to everything in the MBA
+  instance. It can access its own private set of "host" MBA registers, the
+  "global" MBA registers, and all of the "client" MBA registers.
+
+  A "client" of an MBA instance has access to the "global" MBA registers
+  and one or more sets of "client" MBA registers.
+
+  These bindings are focused on describing the MBA from the point of view of
+  a single client.
+
+  As per above, a client may have access to several sets of MBA "client"
+  registers. Each set of "client" registers represents a logical mailbox
+  "channel". However, because each channel may have different configuration
+  parameters and a mailbox "channel" in typical usage means one of a number
+  of identical channels, each channel in a Google MailBox Array is typically
+  referred to as a full "mailbox" and the whole collection of mailboxes as
+  the "mailbox array".
+
+  Mailboxes in an MBA instance have these features:
+  * 1 to 256 32-bit words of shared memory.
+  * The ability for the client to ring the main doorbell of the host and be
+    notified when the host Acks the doorbell.
+  * The ability for the host to ring the main doorbell of the client and be
+    notified when the client Acks the doorbell.
+
+  Some mailboxes may also have the ability to have counted doorbells. This
+  means that the receiver of the doorbell can tell how many times it rung.
+  This is intended for implementing "queued" mailboxes. See below.
+
+  The MBA hardware doesn't have any specific directionality. That is to
+  say, both the host and the client have full read and write access to
+  their shared memory. All mailbox instances have doorbells going both from
+  the client to the host as well as the host to the client.
+
+  The mailboxes can only be used for communication if the host and client
+  both agree on conventions. These conventions are described in the
+  device tree as they describe how the remote firmware is expecting to
+  communicate.
+
+  Current known in-use conventions:
+  1. An RX mailbox with payloads that are of a well-defined size.
+     On mailboxes of this type, the host is the only one to write shared
+     memory. After placing a fixed-size message in shared memory, it rings
+     the main doorbell of the client. The client reads the message and Acks
+     the doorbell.
+  2. A TX mailbox with payloads that could vary in size.
+     On mailboxes of this type, the mailbox client is the only one to write
+     shared memory. The client always writes a payload to the start of shared
+     memory and rings the main host doorbell. The client then looks for the
+     host to Ack the doorbell. The clients of the mailbox have ways to know
+     the size of any given message.
+  3. A half-duplex TX/RX mailbox. This is a mailbox that can switch between
+     convention #1 and #2 above. Since both sides write data to the start of
+     shared memory, the two sides must have some convention to know whose
+     turn it is to send a message.
+  4. A "queued" RX mailbox with a payload of a well-defined size.
+     This type of mailbox is only possible if the MBA instance can count
+     doorbells. On mailboxes of this type, the host is the only one to write
+     shared memory. When the client doorbell rings, the client reads a
+     fixed-size payload from the next "slot" in shared memory and then
+     updates its internal state. The shared memory is treated as a circular
+     queue.
+  5. A "queued" TX mailbox with a payload of a well-defined size.
+     This type of mailbox is only possible if the MBA instance can count
+     doorbells. On mailboxes of this type, the mailbox client is the only one
+     to write shared memory. The shared memory is treated as a circular queue.
+     The client writes a fixed-size payload to the next "slot" in the shared
+     memory, updates its internal state, and rings the host doorbell. The
+     client can keep writing more messages as long as the circular queue isn't
+     full. The client gets an interrupt when the host Acks a doorbell and can
+     tell how many doorbells still haven't been Acked.
+
+  Conventions will be supported with a small number of properties specified
+  for each mailbox.
+
+properties:
+  compatible:
+    const: google,lga-mailbox-array
+
+  reg:
+    items:
+      - description: Host registers (not accessible to client)
+      - description: Global registers
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^mailbox@[0-9a-f]+$":
+    type: object
+    description:
+      Each sub-node is a single-channel mailbox in the array. Mailboxes in
+      the array are spaced 0x1000 bytes apart starting at offset 0x0 of the
+      client register region mapped by `ranges`, so a mailbox at offset
+      `index * 0x1000` corresponds to entry `index` in the global registers.
+
+    properties:
+      reg:
+        maxItems: 1
+        description:
+          Offset and size of this mailbox's client register window within
+          the region mapped by `ranges`. Must be a 0x1000-byte aligned
+          offset matching the mailbox's index in the array.
+
+      interrupts:
+        maxItems: 1
+
+      "#mbox-cells":
+        const: 0
+
+      google,rx-payload-words:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 256
+        default: 0
+        description:
+          The number of 32-bit words in each mailbox message from the remote
+          processor. May be 0 for doorbell-only. If not specified this is
+          assumed to be 0.
+
+      google,tx-payload-words:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        maximum: 256
+        description:
+          For queue-mode only, the number of 32-bit words in each message we
+          send to the remote processor. This is only for queue mode where we
+          need to divide up the message buffer into chunks.
+
+      google,mba-queue-mode:
+        type: boolean
+        description:
+          The remote processor is expecting the shared memory to be treated
+          as a circular queue and that there may be several outstanding
+          messages at once. Only usable on instances with counted doorbell
+          interrupts. Requires exactly one of google,rx-payload-words (non-zero)
+          or google,tx-payload-words.
+
+    dependencies:
+      google,tx-payload-words: ['google,mba-queue-mode']
+
+    if:
+      required:
+        - google,mba-queue-mode
+    then:
+      oneOf:
+        - required:
+            - google,rx-payload-words
+          properties:
+            google,rx-payload-words:
+              minimum: 1
+            google,tx-payload-words: false
+        - required:
+            - google,tx-payload-words
+          properties:
+            google,rx-payload-words: false
+
+    required:
+      - reg
+      - interrupts
+      - "#mbox-cells"
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - ranges
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mailbox-array@5240000 {
+            compatible = "google,lga-mailbox-array";
+            reg = <0x0 0x05240000 0x0 0x00010000>,
+                  <0x0 0x05250000 0x0 0x00010000>;
+            ranges = <0x0 0x0 0x05260000 0x00020000>;
+
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            mailbox@0 {
+                reg = <0x0000 0x1000>;
+                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
+
+                #mbox-cells = <0>;
+
+                google,tx-payload-words = <4>;
+                google,mba-queue-mode;
+            };
+
+            mailbox@1000 {
+                reg = <0x1000 0x1000>;
+                interrupts = <GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH 0>;
+
+                #mbox-cells = <0>;
+
+                google,rx-payload-words = <4>;
+                google,mba-queue-mode;
+            };
+
+            /*
+             * Mailboxes at 0x2000 and 0x3000 are allocated to another
+             * processor, so they are omitted here.
+             */
+
+            mailbox@4000 {
+                reg = <0x4000 0x1000>;
+                interrupts = <GIC_SPI 254 IRQ_TYPE_LEVEL_HIGH 0>;
+
+                #mbox-cells = <0>;
+
+                google,rx-payload-words = <8>;
+            };
+
+            mailbox@5000 {
+                reg = <0x5000 0x1000>;
+                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
+
+                #mbox-cells = <0>;
+            };
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..5e4c23db76b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11425,6 +11425,7 @@ S:	Maintained
 P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
+F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
-- 
2.56.1.987.g2ec0ab4260-goog

