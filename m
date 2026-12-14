Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277237;
	b=QV3DvZk0mb97J6YubvLKTMrhIEa31rPFxuIVU122u8H274v/WPumQw2iQSYE8UBteK4r
	 zSfEnFWP9nVP1Mfm0SLi/qOKu9zR969QjQ3SKOpwyRz/zoLA0tzupeTNkVX/mIQT+mZ0+
	 H49+FO5JcJnXJXmVfgiIeIcU1/R8/821uLyXN4p718IlETqJrJAjU6CGDnHI/K04Zh8d1
	 thBugmvAyXoNMEvW0Ld1hw7zGQ7fuTPU1ZM2Tk7fewo8MYRG6bNs12T648KOStWrmQB1g
	 iPiTnQWBlimnWtZy5mwQQMPZBcEje40qGYCSjVFHFoGjd2/EgPeyip0YvQoBTb4TmLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZImAQmn3B/bDscr8GEuhTdt9YhaTU7DTPwQFAGNP1CE=;
	b=KVCi4SOsj5QxbD7umY0ft6twqCAJzyyrqapaJizWk9dHIssqU8iCIbl6PnO6cVLgSmDv
	 frP7QUPMZtTl5bM/4nM8eSrdGeBj9y/DwVT4IiO1zCfYBaN/oIr2A5BQaAK5wtYZicCyf
	 9hZvJd3/4sg1aAPVCMd9vD/wclV5c0JeMJSVSgxd3d57d5p+9HWWICOCnDTUxUhTDCR45
	 49Xr0L1tKB6wbsm5HaA8QQ1d+KAUBnhdozkELezO57LUF1YywB8grYCTrrwEIt4NjXL1I
	 9S+hOGKCfkAxNtVHgHoznEvMAXXKMyUU93bLqPVsuaDt0rbw/NsrjC9HC97k4CW7a/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QP3ra/Kn";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE337606A322
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 19:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE337606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QP3ra/Kn
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso4898642eec.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 11:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797277236; x=1797882036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZImAQmn3B/bDscr8GEuhTdt9YhaTU7DTPwQFAGNP1CE=;
        b=QP3ra/KnKmHubwzVtQo8eTZYY0nUoLpcUiN6peRp30fGGRzxrWl1HopCDxT95jzSPR
         FXvRzR/9DNCqMgLp1HjzPkJfOPpRfhUcUDvJ1KwTIz8sRWBuh0UWYbw4xsYRD7tSGLVl
         Lw0i3QIW58ziQ2EObKqOsu0rCLBkcoZ6HAuqo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277236; x=1797882036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZImAQmn3B/bDscr8GEuhTdt9YhaTU7DTPwQFAGNP1CE=;
        b=IQW9b/uC/wWc4uPpEuPFHhZ4KFzw33iWEozRitWshbi5XXj2p3Z+2q021da3RUyIUQ
         DcilWtC4cm3UQdrVndTolaiiMnLpYc2Aaj0cSoqPBhkLY9s3yLV+Epp3XOKy/eOjHBl8
         mX/ottDVh7kAkLe/aP2QQhnc1wVJjFJwfFV8t8COpd/mXsx6PP4xeyNYiHcIShXrluks
         QmitfVzaVI1u2tzSix8szjBqO9c/vvB4SD/XZHVkceeTmlwYPWbNn2gSOXuZ8BaJj97t
         /6taJvgTMOpMbYsqgh1QpqnGMPGuvWu+Rit/3cRJDCTSEyjQg9W1bqC5sW5Nujx72DVw
         5IuQ==
X-Forwarded-Encrypted: i=1; AL+hErHz6uqjrmfiZ8h1sQwV8Xs7pGLPaFhVWnQHsqpUX12lnOGMCXANZTVqTpqLjNXfDakguDSEmFZ86ECi2LQPKUFokg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPnrwDpoCmagubX0ArBKerP5Zn7nctYEoseXuD2Z6FZL1t69ca
	1r+Jt3y0tp8QqVCC9s48YKdtYNPqXvt0HEEH0REM/4Z4OJvzhRQsNgNMUsxC6AieVQ==
X-Gm-Gg: AZFdTZcNv+6rHcoOt2NzA7/dV8F+wCTQhyzt/8d0BpYhk+MQDIxGpG6HzJ4jKeYu+sc
	UjSulvd1bGpkLd5tm3oh7raZbHjzJLaBnvRTPCOPkC9H+P7FGfh3axmkspVsTjL34weXNScyLg+
	ZMMiotNsjIv6yMZev/8lAde7Mes3H7MVN1t/J00MmKI+heXUkXApl9dl6m6UPT7A6vwIqQv68ud
	KuGQJm9C++phnEAQgHb5+mP1SumjZ5IDm8l4GaF/LdAhNpSmq/GHp3ez1a143x3xc9ma8ffKC3Y
	8fjCltE0UlJKxxqFkoZSdDzGS90q8SBSplv1ufVSKN2hltyxwYicmDHnMBApEqnBO3q8A1ZOtGX
	IEqkY+GnYeqpCbMbN19b6de46xyQibRa1IsBGpQTazsLKQeNZNj99ZBRkAZ90yX82zLDTsTcwsR
	o0wVw1UuNQ6Dny18E9Nbu3t4XLO/Zo8Kel6GHers8rcnAKKidS+v/2wQ20oK/SJH/wWoKAYJpTG
	wjBXpTrI5wJd9cjVHgJ5fW6II7SzjwtU+80dluIwIPE9R0BRP/OjEzpZNBEZcxvPD0o4pJde+8X
	bk5UsYMDnmP+98zZ7XIj27WsNYJwLKeVSzCdZE6wmkS/eEyNH4SYjeyGEOJ9sCU6wE2lSudU3q5
	MgZu7bEkVycCTSkguM9PSEO8bMyMxc/5XQQ==
X-Received: by 2002:a05:7300:e2c7:b0:387:3248:15b9 with SMTP id 5a478bee46e88-389f643f534mr9602301eec.36.1797277235623;
        Mon, 14 Dec 2026 11:40:35 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f6:a1f6:67ea:f7c0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm27395024eec.23.2026.12.14.11.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:40:34 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Lucas Wei <lucaswei@google.com>,
	Joonwon Kang <joonwonkang@google.com>,
	Subhash Jadavani <sjadavani@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v5 1/2] dt-bindings: mailbox: Add Google Laguna MailBox Array
Date: Mon, 14 Dec 2026 11:39:03 -0800
Message-ID: <20261214113855.v5.1.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214193959.1899277-1-dianders@chromium.org>
References: <20261214193959.1899277-1-dianders@chromium.org>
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

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

Changes in v5:
- Add convention-to-property mapping table to description (Tudor).
- Add maximum: 0x1000 constraint on child reg size (Tudor).
- Remove blank lines between properties in the example (Tudor).
- Collect Tudor's Reviewed-by tag.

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

 .../mailbox/google,lga-mailbox-array.yaml     | 271 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 272 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
new file mode 100644
index 000000000000..10b3d8e8c11b
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
@@ -0,0 +1,271 @@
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
+  Conventions are selected via properties on each mailbox:
+    1 (RX):            google,rx-payload-words = <N> (omit for doorbell-only)
+    2 (TX):            no property
+    3 (half-duplex):   google,rx-payload-words = <N>
+    4 (queued RX):     google,rx-queue-payload-words = <N>
+    5 (queued TX):     google,tx-queue-payload-words = <N>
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
+              - maximum: 0x1000
+                description:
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
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            mailbox@0 {
+                reg = <0x0000 0x1000>;
+                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
+                #mbox-cells = <0>;
+                google,tx-queue-payload-words = <4>;
+            };
+
+            mailbox@1000 {
+                reg = <0x1000 0x1000>;
+                interrupts = <GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH 0>;
+                #mbox-cells = <0>;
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
+                #mbox-cells = <0>;
+                google,rx-payload-words = <8>;
+            };
+
+            /* Doorbell-only or variable-size TX mailbox (0-word RX) */
+            mailbox@5000 {
+                reg = <0x5000 0x1000>;
+                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
+                #mbox-cells = <0>;
+            };
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index aaa778b95277..45aad063b3a5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11424,6 +11424,7 @@ S:	Maintained
 P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
+F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
-- 
2.56.1.987.g2ec0ab4260-goog

