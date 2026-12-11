Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957757;
	b=yoMUF3Lagbj+0czT+5BcsXMYEZtqwDwf5vF3ah7NjhnIVwFy2Nx9CWpi9kH34J8LKCLi
	 Oi2AZ8xwDwxBhBY63JE68EXWc8MZ63eMSi4yebafluaLvb1KQIahcleBn15vxtukuYDPq
	 fdwFOCPDT91tapTqQV4P8BrTjKZ8/a0Sm86ZKN4c0QLh0viLIA7zJtHm6RDv5Z62IO1FY
	 5cwfr2jpF28RCPzV30NtSC+rC4YyqmW4ig9P49V2znZb9y6pHZQkcDwH0nZN4Xj5U4Dwi
	 h53ZmMx9g0v1SpavBfBwd1FUdQHJeHGBAsxqW5oPnclEokS0XE5CLS1jqw2ljIKhOVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/478DFGIQKR3mGUPKHmH7FR+X8TOw6d54XdkFI4eBNo=;
	b=ymqsiYvT3XPwQ4c1TrbXbie7+fcvwYArHVwarMMsPU39GCW1ELAXrMbxrsp/HEuQtwce
	 9CMgMuDSAlmrSyTZVmC3EZr3xxsPc7TpvPnqJwR2KqrhfI7cjrGNJlN2u5Pa/N9aBWafY
	 50Gpt2XR1MwzlR30GHPzjPjPo0kn3/CKakOZWRq6elgX9IKvSyhGS34x2UtDtW938hu8L
	 PdjFvTWr/XBeeSNAMxrPippBLBJR7+5x+w35ohCxhWIHRtw7hRxP/TE0ZRQNExJViVRYY
	 05EWLD9mSqZw6NjFYUVlRmPhx36F8uyNBF1ZDidQ8Sb/gyt2HOhvn2vxmMOpEkskOaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=clxr7eqi;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DE6606A31A
	for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 02:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=clxr7eqi
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55ca0025c1so90376766b.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 18:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796957755; x=1797562555; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/478DFGIQKR3mGUPKHmH7FR+X8TOw6d54XdkFI4eBNo=;
        b=clxr7eqiTA5sTPDV4vWJpKKLDvDyiCAIdzHIF8I8krZ4wmx80vXsCZSLPI5Wet6Ell
         pgrqQ+FgYaE+mVxDYcp//LB3LBc5PFDBKg9vk8UDESHlQtvuff9K4iPUqT1kjs0czvyw
         aGYD17jWF6b6aC5/Lv4DwlnIgEc8VFS4q4Aro=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957755; x=1797562555;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/478DFGIQKR3mGUPKHmH7FR+X8TOw6d54XdkFI4eBNo=;
        b=PVfBNDZngRs3YbhweQJpTu+4gmx7Wp8FunQu877zITsmPdAradazR5W/QA8OXl+9uI
         Lg6lBhqai6fW5c0VlG1j7bJRgcGGw2ct4lg0mQJENKmg+vstcEeTQ0bEzKOrukjJwtPD
         Q8jJxQGdOXFvUrvQ3B3kMBQnM1QzZDZXUjCHZMa8Kgdhe5ADYeWVyWrrffCnS8OVZihW
         Pn5pcGK3TnrTBPyz0F7bUegE9FITM/ryEP3TInYQq45uakUK/o5e1jsfLoT92gtsulph
         d5Hv9BXtXtXvNLKOp4L1Rvn0xur4AXGvIShbCpNBIYuS74Fm2lVv78h7A5nZXYsvaAZJ
         TJfg==
X-Forwarded-Encrypted: i=1; AL+hErGl6SmELREi/zi+gntMKkPMQUoBstt7KTqxxPw/G43qGwGTUWkDiSLvOMF343atmBmh82fhv0tyOweNx7GBn7cIrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEujx9j5xkwm+7nuTDaA1NJGH6p5jWKWjUrzrioqNgThgklOzDu
	KPqsA22oQ0b1ZI0xbNnLC9hVLL4AuNG7axwv2MFDAWRkOfK7g2xbGhQUDK9Xfb0+W10i8y6/HOy
	Z2Yn7Kg==
X-Gm-Gg: AZFdTZfBjo9+sizXmqlvJXyrhWcL28Cg3pdg+kA+ifEaiY//+TcCdsFvvJsZByM1lLP
	Av5StVkUhoZcANuCj7cuphEGkFxf66oDHZjicQRv0uHRhTbbpPdHw0kyJSfRW0G7yepzbfXKqW7
	hLYREc/1NXzCJRTuSaaUx7ygCnpdJVi9vffsQIS6KMmk7at8zr1xUUmhdnIsf24P5sBoygpVfWo
	KehXpRYzOQyIDs7bzGYKAuvO+3cCIbkpzsewViFYUzR+zAwf8kelM240uj/iW6Nkt4Cyru4VM+3
	TRh2eb7qzlhsMy9Zeddcq8WUbOpBZlYm6Jr3V9nI0Nq+ezt/5nGvxb9v7qXmAUmqm+7eHRWg466
	1udOXvF1uEF82JQwlJtkypv8ClKFLZTLKU21RijOurdZiLUuOGjs48pBid+qOjcY5GWBw/jcPCm
	onY5lmd/TUtv01WSqKd+mPPvVoYFeQFqGnPavFfK++Sd/3QXF93f52cFIC9pzp10I8MMplgIyzL
	zsNZEg+aqexSw3raWUxbGRMAkVAZboNcbzwLolwf3vM869f+bbRByyBU8yrDzwqbDwFFlNWcmuo
	9GiEWJugUyFs4+weUp8W+OJ3DWH7UvhVUNFFVWT5wU9fdo4ZG281Tz0I4CZTRSuYdJXIA3HHvPm
	80qlQ8iDKGHQ+7w==
X-Received: by 2002:a17:906:4fcf:b0:c55:78a0:cf5 with SMTP id a640c23a62f3a-c55d11c8453mr75592666b.36.1796957755134;
        Thu, 10 Dec 2026 18:55:55 -0800 (PST)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com. [209.85.221.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36564066b.49.2026.12.10.18.55.52
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:55:54 -0800 (PST)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so187167f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 18:55:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZz7kh5z56mTVgwu3jawnYyPKOPAaVMpKYqPeOjy6R7/o+xls/I8FtfnV7h5R62dYA2DORw/MIEvHiFQa1falSJg==@vger.kernel.org
X-Received: by 2002:a05:6000:481d:b0:4ac:f79a:28ab with SMTP id
 ffacd0b85a97d-4e33a13d530mr1891441f8f.8.1796957751525; Thu, 10 Dec 2026
 18:55:51 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <ebf9f2e6-31f0-4386-8ef0-dac028d82266@linaro.org>
In-Reply-To: <ebf9f2e6-31f0-4386-8ef0-dac028d82266@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 10 Dec 2026 18:55:40 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WbuO4YEGARPcAKgEtjzRN8jvSwiB32h2ZeGNSbW3kL9A@mail.gmail.com>
X-Gm-Features: Aa3M54qEOFDriIzEVf4EiAyiG5UUy6rXq0pK-pCyKDT2Gy9JhgL-tc1HxtsiRPc
Message-ID: <CAD=FV=WbuO4YEGARPcAKgEtjzRN8jvSwiB32h2ZeGNSbW3kL9A@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Subhash Jadavani <sjadavani@google.com>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Tudor,

On Thu, Dec 10, 2026 at 9:20 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> Hi, Douglas,
>
> There are some things sashiko found for v3 that you may want to check.

Thanks, I picked up the Sashiko findings on the DT bindings patch
(subject cleanup and ordering `reg` before `ranges` in `required`) for
v4 as well.


> > The goog-mba hardware and conventions used to communicate to remote
> > processors is described in detail in the bindings file. See the
> > bindings patch ("dt-bindings: mailbox: goog-mba: Add goog-mba mailbox
> > bindings").
>
> this paragraph is redundant with the first

Dropped in v4.


> > +config GOOG_MBA_MBOX
>
> nit: I guess "goog" instead of "google" is okay, as it's also the
> Alphabet's stock ticker. But "goog" is inconsistent with the rest of
> already upstreamed google drivers.
>
> MBA already contains mailbox in it, shall we drop MBOX?

Makes sense. Renamed to `GOOGLE_MBA` in v4 (matching `PHY_GOOGLE_USB`,
`USB_DWC3_GOOGLE`, etc. and dropping the redundant `_MBOX`).

Folks using v4 will need to make sure to update KConfigs.


> > diff --git a/drivers/mailbox/goog-mba-priv.h b/drivers/mailbox/goog-mba-priv.h
>
> This header seems to exist only so the tracepoints can dereference
> struct goog_mbox_info. If the events took plain values instead (name,
> channel, index, payload, length; see my trace comments below), the trace
> header wouldn't need the driver's types and the structs, e.g. the layout
> sketched here, could live in goog-mba.c, dropping this header. A
> per-mailbox name string (devm_kasprintf("%pOFP")) would serve both the
> tracepoints and the IRQ name.

Done in v4. I moved the private structs into `goog-mba.c`, dropped
`goog-mba-priv.h`, and allocated a per-mailbox `name`
(`devm_kasprintf(..., "%s:%pOFP", dev_name(dev), np)`) shared by
`devm_request_irq()` and the tracepoints. For runtime `dev_*()` logs I
used `%pfwP` with `mbox.fwnode` so the device name isn't printed twice;
that also let me drop `goog_mbox->np` and `of_node_put_void()`
completely.


> > + * Copyright (c) 2025 Google LLC
>
> (c) is redundant. 2026?

Updated the copyright headers across the series to
`Copyright 2025-2026 Google LLC` without `(c)`.


> > +struct device;
> > +struct device_node;
> > +struct goog_mba_info;
>
> nit: <linux/mailbox_controller.h> already brings in device.h and of.h, so
> the first two aren't needed, and defining struct goog_mba_info before
> struct goog_mbox_info would drop the third.

Gone along with `goog-mba-priv.h`, and `struct goog_mba_info` is now
defined before `struct goog_mbox_info` in `goog-mba.c`.


> > +struct goog_mbox_info {
> > + /** @mbox: Mailbox controller structure. */
> > + struct mbox_controller mbox;
>
> nit:  the in-line member docs make the struct hard to follow.
> A kernel-doc block above the struct would be easier to read.
>
> I'd group members by who writes them and under which lock.

FWIW this is definitely a matter of preference. I remember at one
point I was requested to do the exact opposite in panel-simple and
move the kernel docs to _be_ inline. ;-) That being said, I don't
really care all that much, so sure I'll move them.

Adopted your suggested layout in v4: top-of-struct kernel-doc blocks,
fields grouped by ownership/lock, and `struct goog_mba_mode_desc`
selecting per-mode ops, ISR, setup hook, and IRQ configuration.


> > +TRACE_EVENT(
> > + goog_mba_process_nq_txdone,
>
> the q/nq pairs differ only by an index. We can have one event per
> operation (send/rx/txdone) with an idx field.
>
> > + __string(name, goog_mbox->np->full_name)
>
> of_node_full_name()?
>
> Would it help to record the channel index and the init flag on send,
> and which tx fifo entries a txdone completed?
>
> > +#define TRACE_INCLUDE_PATH ../../drivers/mailbox
>
> the usual convention is #define TRACE_INCLUDE_PATH .
> plus, in the Makefile:
> CFLAGS_goog-mba.o := -I$(src)

Unified into three plain-value events (`goog_mba_send_data`,
`goog_mba_rx`, and `goog_mba_txdone`) taking the per-mailbox `name`
string (so `goog_mbox->np->full_name` is gone), recording `chan_idx`,
`tx_idx`, and `is_init` on send, and recording the array of completed
channel indices on `txdone` (storing `u16` channel indices instead of
`struct mbox_chan *` in `struct goog_mba_txq` so `txq->done` can be
passed straight to the tracepoint). Also switched to
`TRACE_INCLUDE_PATH .` with `CFLAGS_goog-mba.o := -I$(src)` in the
Makefile.

NOTE: this does mean that the "non-queue" trace messages have a
bunch of dummy data in them, but I guess it doesn't really hurt.


> > +#define CLIENT_IRQ_TRIG_OFFSET 0x0
>
> would it worth getting the definitions a driver prefix?
>
> maybe drop _OFFSET from reg names, or use it consitently
> (CLIENT_OUTSTANDING_MSG lacks it)
>
> > +#define CLIENT_IRQ_MASK_MSG_INT BIT(16)
> > +#define CLIENT_IRQ_MASK_ACK_INT BIT(24)
> these are set in irq_config to enable the interrupts, so they read
> as enabled rather than masks. Is that the hardware naming?
> otherwise *_EN?

Prefixed all register and constant macros with `GOOG_MBA_` and dropped
`_OFFSET` consistently. The hardware documentation does call those
"mask" bits with 1 meaning enabled, which is confusing; I renamed them
to `GOOG_MBA_CLIENT_IRQ_EN_MSG_INT` and `GOOG_MBA_CLIENT_IRQ_EN_ACK_INT`
with a short comment noting the hardware naming.


> > + reqs_completed = goog_mbox->outstanding_msgs - outstanding_msgs;
>
> The hardware only reports a count, so completing the oldest tx_fifo
> entries relies on the remote consuming slots in order. Could this be
> stated here and the expected client usage documented?

Added a comment in `goog_mba_txq_isr()` and documented the FIFO
in-order completion requirement and client usage in
`include/linux/mailbox/goog-mba-message.h`.


> > + for (i = 0; i < goog_mbox->rx_payload_words; i++)
> > + goog_mbox->rx_buffer[i] = readl(goog_mbox->iomem +
> > + MSG_OFFSET(goog_mbox->rx_idx + i));
>
> __ioread32_copy()? Relaxed reads are still ordered before the ack
> writel() to the same device, and it saves a barrier per word.

Switched both RX and TX payload copies to `__ioread32_copy()` and
`__iowrite32_copy()` (guarded when payload size is 0 for doorbells).
I also checked that arm64's implementation emits strictly 32-bit
accesses, which matches the MBA APB register requirement.


> > + if (payload_words && !payload) {
> > + dev_err(dev, "%pOFP: Missing payload for %u words\n",
>
> the dev_err()s in send_data() can be replaced with dev_err_ratelimited()
> since the mbox core keeps a rejected message at the head of the queue and
> retries it in every later send/tx_tick.

Switched all validation `dev_err()` calls in `send_data()` to
`dev_err_ratelimited()`.


> > + if (goog_mbox->init_in_flight) {
> > + dev_err(dev, "%pOFP: Cannot send while init msg is in flight\n",
> > + goog_mbox->np);
>
> this and the next error are client programming errors. WARN_ON_ONCE()
> would point at the offending caller

Switched both checks to `dev_WARN_ONCE()` so we get both the device and
mailbox context plus a stack trace pointing at the caller.


> > + goog_mbox->rx_idx = 0;
>
> This assumes the remote restarts its RX ring together with our channel
> startup. With the CPM client, the RX channel is started before the init
> message goes out on the TX mailbox and as far as I can tell the remote
> resets its rings on that init. Anything it sends in between would be
> read at the wrong slot. Should the RX reset be tied to the protocol
> rather than the channel startup?

Because TX and RX are separate `mbox_controller` instances and Linux's
`mbox_chan_ops` has no reset callback, the RX controller can't directly
observe the TX init handshake. Resetting `rx_idx = 0` in `startup()` is
needed so a rebinding client doesn't inherit a stale slot index from a
previous session when the remote resets its ring to slot 0.

You're right about the window in the CPM client if the remote sends an
unsolicited message between requesting the RX channel and sending TX
init, though. Resetting `rx_idx = 0` doesn't actually solve that. It's
just better than leaving the stale state there. In the CPM client,
requesting TX and completing the TX init handshake before requesting
the RX channel closes that gap; during an active session,
`rx_msg->reset_queue` handles remote-initiated resets.

FWIW: the `rx_msg->reset_queue` concept was added in v3 when I did
some unbind/bind tests and found that it was needed in order to
get things synced up again. I've sent Brian the 1-line patch to
the CPM driver to hook this up properly, but he hasn't sent a new
version since then.


> > + writel(goog_mbox->irq_config,
> > +       goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
>
> is the block always-on? if an MBA instance can lose state in system
> suspend its interrupt enable is never restored.

On Laguna, the MBA instances using this driver (CPM, GDMC, GSA, AOC)
sit in always-on power domains and retain state across system suspend,
which is also why the IRQ uses `IRQF_NO_SUSPEND`. If a power-gated MBA
instance is wired up with `power-domains` in DT in the future, we would
need runtime PM support (and to re-write `CLIENT_IRQ_CONFIG` on resume
if channels stay open across a power-down).


> > +static const struct mbox_chan_ops goog_mba_chan_ops = {
> > + .send_data = goog_mba_send_data,
> > + .startup = goog_mba_startup,
> > + .shutdown = goog_mba_shutdown,
> > +};
>
> see my goog_mba_mbox_init() comment below. send_data(), startup(),
> shutdown() and the ISR all branch on the mode. Per-mode ops and ISRs
> chosen at init would drop those branches and the runtime
> "init only in queue mode" / "can't TX on RX-only queue" checks.

Split ops, ISRs, and setup hooks per mode (`simple`, `rxq`, and `txq`)
via `goog_mba_modes[]`.

Two small caveats on dropping those two runtime checks:
1. `drivers/mailbox/mailbox.c` calls `chan->mbox->ops->send_data()`
   without a NULL check, so `goog_mba_rxq_ops.send_data` still needs a
   small stub returning `-EINVAL`.
2. `goog_mba_simple_send_data()` still rejects `mba_msg->init == true`
   with `-EINVAL` rather than silently ignoring the flag.


> > + if (of_n_addr_cells(np) != 1 ||
> > +    of_property_read_u32_index(np, "reg", 0, &reg_offset))
>
> of_property_read_reg()?

Switched `goog_mba_get_msg_buf_words()` to `of_property_read_reg()` and
`IS_ALIGNED()`.


> > + } else {
> > + goog_mbox->irq_config = ENABLE_HOST_AUTO_ACK |
> > + CLIENT_IRQ_MASK_MSG_INT |
> > + CLIENT_IRQ_MASK_ACK_INT;
> > + goog_mbox->irq_status_mask = CLIENT_IRQ_STATUS_MSG_INT |
> > +     CLIENT_IRQ_STATUS_ACK_INT;
>
> were all 3 modes tested with this driver?

Yes, all three modes have been hardware-tested on Pixel 10 Pro XL
(Mustang). TX queue and RX queue modes were tested both upstream (with
work-in-progress Laguna CPM, pinctrl, PCIe, and RTC drivers) and in our
downstream 6.18 Android kernel (including multi-threaded CPM ping stress
tests). Simple (non-queued) mode was tested in our downstream 6.18
Android kernel against GDMC (multi-threaded 4-word half-duplex TX/RX and
oneway ping tests) and AOC (doorbell-only 0-word TX/RX plus 1-word
coredump trigger, using a local downstream `google,no-txdone` patch that
I plan to follow up on separately).


> > + of_node_get(np);
> > + ret = devm_add_action_or_reset(dev, of_node_put_void, np);
>
> we shall introduce a devm_of_node_get(), I can look into this.
>
> Until then goog_mba_of_node_put()? The unprefixed name looks like an
> OF core helper

No longer needed in v4 once `goog_mbox->np` was replaced by
`goog_mbox->name` (for IRQ/traces) and `mbox.fwnode` (for `%pfwP`
logs), so both `of_node_get()` and `of_node_put_void()` are gone.


> > + ret = devm_request_irq(dev, goog_mbox->irq, goog_mba_isr,
> > +       IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
> > +       NULL, goog_mbox);
> > + if (ret)
> > + return dev_err_probe(dev, ret, "%pOFP: Failed to request interrupt\n", np);
>
> devm_request_irq() already reports failures with dev_err_probe(), so
> this can just return ret. Also, with a NULL devname every mailbox
> shows up under the same name in /proc/interrupts. A per-child name
> would tell them apart.

Dropped the redundant `dev_err_probe()` wrapper and passed
`goog_mbox->name` (`"<dev>:<of_node>"`) as `devname` so each mailbox
across all MBA instances has a distinct name in `/proc/interrupts`.


> This is ~165 lines mixing parsing, validation, mode specific setup and
> common registration. With the v4 properties, splitting it by phase might
> read better. ...
> With a per-mode table holding those plus a setup hook for the
> mode-specific allocations, goog_mba_mbox_init() wouldn't need the switch
> I suggested at all: parse the mode, pick &modes[mode], call its setup,
> then do the common registration.

Restructured `goog_mba_mbox_init()` this way in v4: it maps the child
window, calls `goog_mba_parse_conv()`, picks
`&goog_mba_modes[conv.mode]`, calls `desc->setup(goog_mbox)`, and
completes common controller and IRQ registration. It's much easier to
follow now.


> > + mba->global_iomem = devm_platform_get_and_ioremap_resource(pdev, 1, &global_res);
> > + if (IS_ERR(mba->global_iomem))
> > + return dev_err_probe(dev, PTR_ERR(mba->global_iomem),
> > +     "Failed to iomap global region\n");
>
> devm_platform_get_and_ioremap_resource() already reports every failure
> with dev_err_probe(), so this can just return PTR_ERR().

Dropped the redundant `dev_err_probe()` wrapper (and updated the index
from 1 to 0 to match dropping the host region from `reg` in the v4
bindings).


> > +struct goog_mba_tx_msg {
>
> could the lifetime be documented here? A short overview of how each mode
> is used would also fit at the top of this header, since it's what client
> drivers use.
>
> > + * Callers must ensure no other TX messages are in flight when sending
> > + * an init message and must wait for its TX completion before sending
> > + * regular messages.
> > + */
>
> worth saying what happens if ordering is violated
>
> > + * Passed as the @mssg pointer to the client's rx_callback() when a message
> > + * is received on a goog-mba mailbox.
>
> maybe worth mentioning it is valid only during rx_callback, which runs in atomic
> context

Added a top-of-header overview of all three modes, documented
`struct goog_mba_tx_msg` lifetime (valid until `tx_done()` or blocking
`mbox_send_message()` return), noted that `@init` ordering violations
trigger a one-time warning and return `-EBUSY` (and `-EINVAL` in simple
mode), and documented that `struct goog_mba_rx_msg` and its payload are
only valid during `rx_callback()` in atomic (hard-IRQ) context.


> > + bool reset_queue;
>
> is this used somewhere?

Yes, but not in code that's been released. ;-) As per above, when testing
v3 I tested the unbind/bind path and found that we needed this to make
everything recover. Even though unbind/bind isn't a terribly realistic
use case (the queue-mode user in LGA is so core that the system would
generally grind to a halt if it is unbound), there could still be
conceivable cases where we needed to reset the state. I sent the one-line
patch to Brian where the CPM client sets `rx_msg->reset_queue = true` when
it receives a remote reset/init header from CPM firmware (which writes the
reset header at slot 0 without advancing its write pointer, so the next
regular message also arrives at slot 0).

Thanks for the thorough review!

-Doug
