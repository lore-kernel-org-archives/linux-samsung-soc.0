Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957792;
	b=T2zTgtnlInQ1zL6dlz7bMWq0DRJ5RThDp6ShWmuUEc2CJI8CovROGtKvpid2v4aAGisx
	 ZYVe53yqR8skuF0cDVM/2Y0Qv5B+Ve0ycPSqbqYWfH5r3wRp6ddNBnw2ewN/sIfkNt5PL
	 NpSHS7kpfglCh3L32e0W5hVvUqxA+elIOOzXXMKjMxFE8vs+7YySoml2h2No4U632ZL5a
	 vhv67AhD4yrdYr1OCyZ3AuZGGlBj1TQ4L58qSjaeHn6AAygaUgWAkydgK1Z/yR8QQCqLA
	 Fp0SddftZAglmk2VSi23nm8iT3vrZ/jA01AWXyPOUdKSZwmiu7YTQWZ0IJf0/1hamkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2hl07c8dYGIqyIOAO40PkqQg3R1HIJExkt5nE40kMkQ=;
	b=mnq4zncpEVboRPrXxI2yo4/JQf/Sy576AwIViqlc5ScWMAhpM5Muxck7jZtHSO3bDW9J
	 cNJkL2vFhwz9exfbKuAly2v6HYLgUjTHuYNb6ZWu36f45Pf4c3PA03oJtokeie9eD0VCw
	 lhMal1iWGReb2nSrR1lRRXxkz9h/4wOy6ZmL2zp0HV22kdZ94LlP6zia+x/CVfPiGZtqT
	 Jn9O7UcG6jTz0CaVTDlv39czvDNxsxwzUUohd60qjlQyt/B0bWrZF8tJnPzDshiG7Mez4
	 8KoS4MAZa/64IuyjYSs0daDq986nCDh9EQkYxq1VUc+pkyziov/ScdpgTleIGp9QBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Gi6JWHGu;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F3D606A334
	for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 02:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F3D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Gi6JWHGu
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f9938cso150921c88.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 18:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796957790; x=1797562590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hl07c8dYGIqyIOAO40PkqQg3R1HIJExkt5nE40kMkQ=;
        b=Gi6JWHGuHO9bOaWNHEQBX8ywTTiGFuO2r6Xd5qeb064/EB+g7DqcuO0R2a+AO0peMT
         9Gj/Jlpns/pTwELeP6wzwLzi4fUlAcDMCTa2EXL6XPQPhvZFCpagSYLWEU/e/sZqlqbM
         8dEXsjD7Q1WsmMaVzd1MIV1gWSCrWfPBjSjrk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957790; x=1797562590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2hl07c8dYGIqyIOAO40PkqQg3R1HIJExkt5nE40kMkQ=;
        b=fdivUPsS3HDnRdrWGWTc3ntGqZhcjImU5oUnG933sj0EvYHM8Pe7c+uZNi1G9kFX1v
         3Sy6TNqLloz+K6AW4KIcFMjG5kCOXFlffqWpHHaAxhwC0gVjTGf8grVuQMsQk0xKpTYK
         yIXhqyhWevL8FzdIvomB6H54eR8ryrNFoGWM36ZMpc2xSbkN/sNylNb1x1h+qNwUJ/BF
         sDTZwWB3z1FKZOrocY3ePT1avBLwEvzlehzKQXl7vg54nRvJvMh6RKSdTX9xC4Kf3YNt
         gOTaubVexgdgJ5q3liXTKSarmq0ws3alNvg1o1iecXral1y5D43o3EbVgYzb2Ky5GOxs
         roMA==
X-Forwarded-Encrypted: i=1; AL+hErEO1qP9D1zRZc0fbO483JuMlujGlk8K0Udcm0HWFkPQTBudZB+RPTLEtsqr4ARlg8l6BXmSwXaGYW+QamJswmS8PA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9p5y5mLNAVo94r69Hl106KzWzGpoSF2sTfWIHxQngaOaL7qvvy
	v1KirWzqdtLWNt96larlwYTC2Wj3Qs+L57m93O0wP0jjbmcs1GMmF9QTrfXckaorZA==
X-Gm-Gg: AZFdTZcFICeHHY1ay3mglzUjXjMQxAdwo8/+8y1OOtxskPfsU5P2+iojewXePkMKz9o
	9CmTBhTSWLCX5kJWTc8njJUgZ66LT24SX4BkhKvjc0QBaNuNUSqqY3BiVB8912WROGceVMewJM+
	pusCi8/RUAOjo8A3PbHC49yVGPEXizUIqk/eDZoiaMdGhiMC5z8D3w0JJF2DUObMvH02WWbllmp
	YLeDgL7zSR8cX6sl6AtQyhCf5VrR/9gDUa+kNvRxi6RxAOZDKn7c1Msq8HspJa4NXw6PY2C2Ezv
	sj2pKyAZpsOvFPYMxPBYTvtRNoSaknMscK6jqz22gW36L5ln49ZbKCAA/LZr+IhCAW+L8sEjsG0
	uywvmjF2tk5hieMKSsidAPDTNLES5BmeljhnWvePopP6GSTyCyBeHnySNweGXvl2IHN4FHxwJPa
	UGNGp8UQujcKJHBxihFY+/XWYQD5Pn1X/EWz9nvknG+rjDvXyNnmwbJjabjiLPL6bpPx2q1ujZb
	z3/c+d81L7De4Sh8as9qBf6uFxW9qlBBsrjxr8oPhYbTmBTCc4BAqaAqw80OncVnUkmCiqlwV9V
	u0L97wyQ2EBD3z+/cGuhzHkUS2hXLdg0aks0cY/58zHItc2CEdi0l9YdHL+r3/xpbcuy4u4joJw
	qm1lsqLYqGBYlroOjLcdvugLejTensqvvJqM=
X-Received: by 2002:a05:7022:b182:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b614d5315emr1187091c88.4.1796957789884;
        Thu, 10 Dec 2026 18:56:29 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f3f:75a3:fcf5:4186])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm907768c88.13.2026.12.10.18.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:56:29 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox Array
Date: Thu, 10 Dec 2026 18:56:12 -0800
Message-ID: <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211025619.3129204-1-dianders@chromium.org>
References: <20261211025619.3129204-1-dianders@chromium.org>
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

Note that the parent node uses the generic "mailbox" node name even
though it is only a container for the array and is not itself a mailbox
provider; each child sub-node is an individual mailbox provider with its
own `#mbox-cells` property.

Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

Changes in v4:
- Drop redundant "bindings" and stale "goog-mba" from subject (Sashiko).
- Order reg before ranges in required (Sashiko).
- Clarify that global registers are read-only for clients (Tudor).
- Drop client-inaccessible host region from parent reg, keeping only
  the global registers (Tudor).
- Constrain ranges to maxItems: 1 (Tudor).
- Enforce 0x1000-byte alignment on child mailbox node names and reg
  offsets (Tudor).
- Drop redundant default value wording from google,rx-payload-words
  description (Tudor).
- Replace google,mba-queue-mode and google,tx-payload-words with
  mutually exclusive google,tx-queue-payload-words,
  google,rx-queue-payload-words, and google,rx-payload-words (Tudor).
- Use generic mailbox@ parent node name in the example and note that
  the parent is not itself a mailbox provider (Tudor).
- Add comments describing the non-queued example sub-nodes (Tudor).
- Update copyright year to 2025-2026.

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

 .../mailbox/google,lga-mailbox-array.yaml     | 274 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 275 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
new file mode 100644
index 000000000000..05a3d5d4a465
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
@@ -0,0 +1,274 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright 2025-2026 Google LLC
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
+  (which are read-only from the client's perspective and expose hardware
+  configuration such as per-mailbox buffer sizes) and one or more sets of
+  "client" MBA registers.
+
+  These bindings are focused on describing the MBA from the point of view of
+  a single client. The parent node represents the MBA instance as a container
+  and is not itself a mailbox provider; each child sub-node is an individual
+  mailbox provider.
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
+    maxItems: 1
+    description: Global registers
+
+  ranges:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^mailbox@(0|[1-9a-f][0-9a-f]*000)$":
+    type: object
+    description:
+      Each sub-node is a single-channel mailbox in the array. Mailboxes in
+      the array are spaced 0x1000 bytes apart starting at offset 0x0 of the
+      client register region mapped by `ranges`, so a mailbox at offset
+      `index * 0x1000` corresponds to entry `index` in the global registers.
+
+    properties:
+      reg:
+        items:
+          - items:
+              - multipleOf: 0x1000
+                description:
+                  0x1000-byte aligned offset of this mailbox's client register
+                  window within the region mapped by `ranges`, matching the
+                  mailbox's index in the array.
+              - description:
+                  Size of this mailbox's client register window.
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
+          The number of 32-bit words in each mailbox message received from the
+          remote processor on a non-queued mailbox (RX-only or half-duplex).
+          May be 0 for doorbell-only.
+
+      google,rx-queue-payload-words:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        maximum: 256
+        description:
+          For a queued RX mailbox, the number of 32-bit words in each message
+          received from the remote processor. The shared memory is treated as
+          a circular queue of slots of this size. Only usable on instances
+          with counted doorbell interrupts.
+
+      google,tx-queue-payload-words:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        maximum: 256
+        description:
+          For a queued TX mailbox, the number of 32-bit words in each message
+          sent to the remote processor. The shared memory is treated as a
+          circular queue of slots of this size. Only usable on instances with
+          counted doorbell interrupts.
+
+    allOf:
+      - if:
+          required:
+            - google,tx-queue-payload-words
+        then:
+          properties:
+            google,rx-queue-payload-words: false
+            google,rx-payload-words: false
+      - if:
+          required:
+            - google,rx-queue-payload-words
+        then:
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
+  - reg
+  - ranges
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
+        mailbox@5250000 {
+            compatible = "google,lga-mailbox-array";
+            reg = <0x0 0x05250000 0x0 0x00010000>;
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
+                google,tx-queue-payload-words = <4>;
+            };
+
+            mailbox@1000 {
+                reg = <0x1000 0x1000>;
+                interrupts = <GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH 0>;
+
+                #mbox-cells = <0>;
+
+                google,rx-queue-payload-words = <4>;
+            };
+
+            /*
+             * Mailboxes at 0x2000 and 0x3000 are allocated to another
+             * processor, so they are omitted here.
+             */
+
+            /* Non-queued RX or half-duplex mailbox with 8-word RX payloads */
+            mailbox@4000 {
+                reg = <0x4000 0x1000>;
+                interrupts = <GIC_SPI 254 IRQ_TYPE_LEVEL_HIGH 0>;
+
+                #mbox-cells = <0>;
+
+                google,rx-payload-words = <8>;
+            };
+
+            /* Doorbell-only or variable-size TX mailbox (0-word RX) */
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

