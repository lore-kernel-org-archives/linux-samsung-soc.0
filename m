Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745951;
	b=RiCuQiGzgJO4Hk7GW7QzwaBpCiwRfALndAJ9KhA4FvZjmL+e8hyjFGTv6la4mEr/GlHt
	 TnHZxkXnVJwgGoXcLP3GlEBVh0JaLu0FMlzb4RStqJ3vxEIp6Kl1laDuhZ/7p/qbLMzqj
	 F6mcvN9C2SqRAAq6YV0BFi49D0L/sjvIvHEuIg2YwOy9RpPFXJcIrhDgRoODbWFlPbZWW
	 byFROVdyXIrjZbcQ0YA4m2P/x3nl/T+0Z4M30uEsZgGIvlxgjzTMhhtWQGwDJqKfIPqM5
	 ePgTQB275HdrVe5aG5NBWu9IrQQ3A2BwYdG4iFb1Hyegmy3tlKMo4KU1SnrVxWfrf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
	b=D2T55xtnjHFwIa5v6FjTRXfHl/eKrghSiIaoElVrg0WGan/mq9FwJpfvmCOHsRjuse+E
	 axykV174IDHlvA+OtMDd4pDK4Os5lIwIhQJrfq4U6roYdhoWLp5+J4BZXMTI8xhhKeFtg
	 FNDbENTcy0VcB+j0PL/xP4k57EuUChhtakEEmzpgfD8/vu5x64BdtjeSaXVlocfC7h0fR
	 71SrDptXbgcUWS9rcp7IAC2Lh0TBdSNbJns17GddA0KKmDN/upoLTbial5J4Q3Q6xJGZb
	 KlrieDaEkEyxC7wZUyR63rSbnA4si/aFzonhlbET/MMeVXJ/8cwn74EtFd4MHJy5YPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FDBjCbG6;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A985606A32F
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 16:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A985606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FDBjCbG6
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so48500535e9.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 08:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796745949; x=1797350749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
        b=FDBjCbG6yUshfoJfqh6rdT71/FKhCOjHJ+myUMzI4btnFgT6JBPOwjg3VPnNKVGPgt
         WFbqxh5C6za7/Vls1C5O1rHynZMsPWN7gQQUVJCw7b8H5BDf+61xc2INMzE8pCH3PD4h
         SA3zmJosYarIJppJ3q6bTo7N8K569ED+OcghUqqLTGhXDCBTkKWTubTg6H7yJvgw9j4Z
         mbfbGAqimKew0ENf1Mxd99Y3tr1fT6mOCb6scI5XmVWqlFOR6eoKjNofsY0jcbIbYbyc
         3w5DCsSHY6MY4noQezK2k8KaBrUOMBTiE4uOrY0rmkv15d/hvi1aoKh6qMaTLmDJ/2XR
         xCYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745949; x=1797350749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
        b=DltDuVwZusPOg96JLw0Dcp2R0BTYW/Z5tgCkNWHnbQ3Op2lP9mYmozg0AMeGfscJlw
         +6V8ozSVheaki/cmxQxQbqZvkBr1tj/PnqZXRUyJSr1WXVC+0GI0+LOYYWWElp8fZxdC
         hLdVZXHx/5xcZQYIV51XMulcl5PzHtzv4vzFSJ9Von/fbo+V00/CiIptOm8Ghvt0DG05
         Pt/ibfjLxXAZeQ4xukeI8QY/5jAszsbj9RawNCs7XAzV+dRy7cFJhhA8bdgcKFMCC50L
         NLBjX2b/ccyM9HxqgIL8hPEb00+4jhpsPndXyq0mgazKLHxluY/Y5n3FmlChQbEWqFpF
         ynzA==
X-Forwarded-Encrypted: i=1; AL+hErGrAQ6Ok/efvZG5hoAMAt7u3WW8SdLoXaxbETzUpdDHsDrCvHEKzQcSIt2tetGz5SH7QmTDwWH/U57Bq526FXGFbA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8zSmPI/ur3SgAZLcwDtNvYNaUGxg3Q09N6Ik6E+/v7dWFI5KoB
	h2tlFW10Sv97o2j0eJwG1ldhvzABXRqtewxbYVeXSaIAx+Lt5HVj/c0/js7dkWDssZM=
X-Gm-Gg: AZFdTZe0VDIbDk99u8BBVmOz8TlCIg2KikvQ/syqFqLdxoPrqIOErwJDAGgAyfzhL+0
	dLL+6r3K7iXg5UicFyFf2EL+G29mKaROJuu8buGYoVGiYHWVeInYMyHHL00AHRDosasPBDUhitn
	O43txJlBU3S/T9svc8RoHnEIwPbLSkOI+v+rLYKXpUFQNbXADYS6l86/hTACg7SACDKQhy4Vbq+
	pnxTQc+NdkAMtnXTBJoKX5qxMYPaNHbRLc19Jfgg78fwWFkqIzrDR5Qj6iRRHT1DtgR3umqFX14
	ATxmnOpxKabDF38CBVq4LWjUIyO3BitrUhJrINZoqyQrr4PkOHJx3LCx0LIFQYtPmq3Lb3o/S7w
	rz28epdFjwjoCd7YiJsMiVZNY+YzrPAnl3FSXD0kt2kqEFwfo5mNpKexWFUzwb/Ju8cI4dpXVF3
	zxEfKE8yX0DTUUsBlHs5n2M1MSjWNQLjw6DFk7h1Tnvu4P+2vL+Gc/cfIQuZZNBm7oM4Ym/yFc8
	g8g3QgDfC9Y1BON5cVcCQ+iXzoH1akxik1FkgsLHo8ImxW/TgIB2wBCDLc7vaAqf18AteyPIwzN
	R9I95XC8PAuipr8d8snRydIzKmL0OS2qtEjy
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bbeb84cd78mr285443565e9.7.1796745948811;
        Tue, 08 Dec 2026 08:05:48 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm82717095e9.13.2026.12.08.08.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:05:48 -0800 (PST)
Message-ID: <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
Date: Tue, 8 Dec 2026 18:05:44 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>, Joonwon Kang <joonwonkang@google.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Subhash Jadavani <sjadavani@google.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Douglas,

> +  The "host" of an MBA instance has full access to everything in the MBA
> +  instance. It can access its own private set of "host" MBA registers, the
> +  "global" MBA registers, and all of the "client" MBA registers.

would it worth to specify that the global registers are read only?

cut
> +
> +properties:
> +  compatible:
> +    const: google,lga-mailbox-array
> +
> +  reg:
> +    items:
> +      - description: Host registers (not accessible to client)

why an AP-inaccessible host region is described?

> +      - description: Global registers

if both items stay, maybe add reg-names too?

> +
> +  ranges: true

ranges: true allows any number of entries. A maxItems: 1 would document the
single client region

> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^mailbox@[0-9a-f]+$":
> +    type: object
> +    description:
> +      Each sub-node is a single-channel mailbox in the array. Mailboxes in
> +      the array are spaced 0x1000 bytes apart starting at offset 0x0 of the
> +      client register region mapped by `ranges`, so a mailbox at offset
> +      `index * 0x1000` corresponds to entry `index` in the global registers.
> +
> +    properties:
> +      reg:
> +        maxItems: 1
> +        description:
> +          Offset and size of this mailbox's client register window within
> +          the region mapped by `ranges`. Must be a 0x1000-byte aligned

can we make the dt schema check this constraint?

> +          offset matching the mailbox's index in the array.
> +
> +      interrupts:
> +        maxItems: 1
> +
> +      "#mbox-cells":
> +        const: 0
> +
> +      google,rx-payload-words:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 256
> +        default: 0
> +        description:
> +          The number of 32-bit words in each mailbox message from the remote
> +          processor. May be 0 for doorbell-only. If not specified this is
> +          assumed to be 0.

("If not specified this is assumed to be 0"); default: 0 already says that

> +
> +      google,tx-payload-words:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        minimum: 1
> +        maximum: 256
> +        description:
> +          For queue-mode only, the number of 32-bit words in each message we
> +          send to the remote processor. This is only for queue mode where we
> +          need to divide up the message buffer into chunks.
> +
> +      google,mba-queue-mode:

so google,tx-payload-word implies google,mba-queue-mode but
google,rx-payload-word doesn't.

Would it be cleared to encode the convention directly, e.g.
google,tx-queue-payload-words,
google,rx-queue-payload-words,
google,rx-payload-words

Or maybe have a single convention property, e.g.
google,mailbox-mode = "rx", "tx", "half-duplex", "rx-queue", "tx-queue",
and google,payload-words.

cut

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    soc {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        mailbox-array@5240000 {

mailbox-array isn't a generic node name. Shall we use mailbox?


> +            compatible = "google,lga-mailbox-array";
> +            reg = <0x0 0x05240000 0x0 0x00010000>,
> +                  <0x0 0x05250000 0x0 0x00010000>;
> +            ranges = <0x0 0x0 0x05260000 0x00020000>;

if host, global and client regions are always contiguous within
an instance, we could have a single reg covering the whole block.
Is the layout fixed?

> +
> +            #address-cells = <1>;
> +            #size-cells = <1>;
> +
> +            mailbox@0 {
> +                reg = <0x0000 0x1000>;
> +                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,tx-payload-words = <4>;
> +                google,mba-queue-mode;
> +            };
> +
> +            mailbox@1000 {
> +                reg = <0x1000 0x1000>;
> +                interrupts = <GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,rx-payload-words = <4>;
> +                google,mba-queue-mode;
> +            };
> +
> +            /*
> +             * Mailboxes at 0x2000 and 0x3000 are allocated to another
> +             * processor, so they are omitted here.
> +             */
> +
> +            mailbox@4000 {
> +                reg = <0x4000 0x1000>;
> +                interrupts = <GIC_SPI 254 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,rx-payload-words = <8>;
> +            };
> +
> +            mailbox@5000 {
> +                reg = <0x5000 0x1000>;
> +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;

direction isn't described for non-queue mailboxes. This could be
doorbell-only, variable size TX or half duplex.
google,mailbox-mode and google,payload-words would work here too.

Cheers,
ta

