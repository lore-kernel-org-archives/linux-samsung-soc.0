Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681947;
	b=PFGIzpjjcBIz3YVl1twarE2n142RvRgyjs4qvJYLhBDYywvIuN39GItxUSWw+hk3Kg0W
	 hTfW0sYStpFtJDPkiwbApXHfZHnw0SUnNEAOIoryD02BTbrjKp32Fi0rB/HX4gBP6P0Hj
	 qPWfzWZx9ZVxqy2CBy6fb3tZLG46SO4ZcEX24EaExQ2LMFPp5LEY36D6bGLGX615zKSlQ
	 k+jPaL2VoP+bTTXkL84lJj29ExudFhpROuzp7WQu5J00JaZQwpFWrpAm7KX6plVX0jtmP
	 EpNNoauOYLqN63Hh2vwbekucrrS89uWjSHi621o1plL4FQxOXsXTY2lFcmc0YN9KSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
	b=o+/kcMDy45OrLuirn5NMQ7s6S/VQQW8Nt7Sd10ykoRfl5GY6P5jVgTV7foCdFMtOvM0Q
	 Jkq072L50tJBHDYLTD/3Tp7nGuZkQNGeDPLrFs2HWgetTozfflxgWJpONNbTXIrC/pNo4
	 /JqAF3H46Tho1J61OUirJpOXyvc2yJyE4aI+8MVxja19pavfqkGPVlVDAQmrOKr/HluVc
	 Byw4w9hZytKlCGAkFurIHtbMikhjmYN2tUe/A/BXt0csiU9zQlgavNHzlIYp6udMcB6tb
	 rC93NNcPacq2fzNWdaCTU/7/Wlj/xP6hjVi+YGEE4GuV+0i01Z+GtG1c3hewgOIkaYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mq0gzp0R;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CCA606A330
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 22:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CCA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mq0gzp0R
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4740419a12.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 14:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681946; x=1797286746; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
        b=mq0gzp0RjY6UCXmYUT5XQowuz7vw3Lb+ddI/hB9FSbKVa42/cL8NxTzmvIU9z6UdFq
         JGPTKxsWH/FKwoHYABiK9TpgdGARiLMQAsbI8Aw34nFPSzlTWwAlBGtZ8+raEMyiKKnG
         ysHGnPWYhAaT1KCwisSQ633UB8rtfZAlsVx40=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681946; x=1797286746;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
        b=elZEXSbAzcXs7PSq17h90hxgmcTMBVSqw0nLnGxSO32mfG6MP619WxgY9kYNkGtF+B
         sg537orlNn5y2bPudTy7u7EQHJT8oSJ0gngdv5WSqQEszsfPYxa/bJpuXEC+/IbegFrE
         X5gXpDqGia4RQM1L9PESooS5rHo1ZZKo4ITwGmRaN8tKOocDPmEcFk6TRoYAqV5zGCeN
         h08GF0kZWboYMFrPl/ffd4AOs+RzEPfPLtAnYe4I25fa314GE+fsR9vSVcaQb7wj7k+t
         qAwQtOjU/oG1XkFJRXvZikjO2v+0XgXk60r4+NvtckfUkpa/gh+b7M/uWsdLMDf/B70+
         +Vmg==
X-Forwarded-Encrypted: i=1; AL+hErH7mOFmgKtOwIimlZsCh2KGybGEdlHOQKiVhr55DJ0sxAbIxCWL+8Yu0GtHYt+an+TYxift04lPqPOSgS2oEU3PvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFU1bDdtJiX4acUAwWblYclZNt58MWDAiC2hKX+CxMI+Q91MpFr
	9Sw4jWMOTy1czPZqoYrWBVGGJkdvkzcD7eEB86+e3u63WgZmY6BC5evWBaCCtMFeCrC5CkSZsqm
	7UXRDRdh4
X-Gm-Gg: AZFdTZcMGUFD80UNiBPmPi3suKLTnbCAYSeAQxe/Pwj91VcLk1jxDAA8jRG67O7cTrm
	BwGJfKsyQP1QbvM51VU13OqQAFDzBWUS9X10bo0TxraZS8zmUQHXs7giUazbyoOsqqZRd9vpPq2
	tgtg/tDarV6rKrIoihij4dLF+P7jLJFH8KoMn+Q5ECGGdapfL0md58xid5IYoq7bHQTr5KLQKQ+
	qfEcI+cR03hV5Ksbn14+qM77t4r/l04PUvZBKgYaaMI3ZmqDh3Gz4Np4TcNx1Y19j4ckIxO4UgJ
	+9oGOUOKSCz+Hvttc67HoHQsKX1EVLYhEg/YgcAQbSjQPC/mPPGgVykxk4neRyqn9Y9vcRhHMst
	o0sD1mkXpi8d9VuYb+R44ZktxCLQmkR0Y8BEpJULOQFG+LjSRn3+sczOhmoeTtuWqIsvzusrj1R
	s5f5mFxMmDTVMkg1YSZ2DLMLYtsEk5iTi6ChhWKpLF+0oS+4dly6dO6OtABdG7N4LlDyJCqzZCL
	5GP8f+ZqRCLmE5H1IRT2g7DeEIW5zj/y7xDu5nD3t+2/qeIFmTIph9OMQe742K1OsmgmQZ8ErIn
	2zn7HOJ6ufswPaD437YfI4ARk3sCLTDBe6e6c0UBQIbLDRL0eajvczRfaj/ybn3qeuM=
X-Received: by 2002:a05:6402:249c:b0:6b7:749:4bff with SMTP id 4fb4d7f45d1cf-6bcc203e4e3mr6530172a12.26.1796681945530;
        Mon, 07 Dec 2026 14:19:05 -0800 (PST)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com. [209.85.128.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm3415222a12.15.2026.12.07.14.19.04
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:19:04 -0800 (PST)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so24455835e9.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 14:19:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7+6RYp7EphMrr0Dgv04+3mYv9gvAV+ZITElwQWNjMAxDEJF07bHSMc7d+TBvbJ0m6jz1/p3Eo7JaKY75J3+aGew==@vger.kernel.org
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id
 5b1f17b1804b1-4bbeb8bcf84mr226170615e9.28.1796681943713; Mon, 07 Dec 2026
 14:19:03 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023235408.3063350-1-dianders@chromium.org>
 <20261023165211.v2.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <CABb+yY3KCJkdVZ6Q0bHFKXYCmW=7-HVQATBTqMv+FJcAvD4ynw@mail.gmail.com>
In-Reply-To: <CABb+yY3KCJkdVZ6Q0bHFKXYCmW=7-HVQATBTqMv+FJcAvD4ynw@mail.gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 7 Dec 2026 14:18:52 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VTOhySvhz5dzBUJQi9AdBu02xgP_SZMFWEjL8ncuHbBg@mail.gmail.com>
X-Gm-Features: Aa3M54oMgRGlk6zuA5omvUB2EetTx5vkhzx9eA3wQIXw7MmqctYPgMs9QG0lgCo
Message-ID: <CAD=FV=VTOhySvhz5dzBUJQi9AdBu02xgP_SZMFWEjL8ncuHbBg@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Joonwon Kang <joonwonkang@google.com>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Brian Norris <briannorris@chromium.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jassi,

On Sun, Dec 6, 2026 at 9:24 AM Jassi Brar <jassisinghbrar@gmail.com> wrote:
>
> > +config GOOG_MBA_MBOX
> > +       tristate "Google Tensor MBA Mailbox"
> > +       help
> > +         An implementation of the Google MailBox Array (MBA) driver present in
> > +         Google Tensor SoCs starting with Laguna (G5). It is used for
> > +         inter-processor communication between the application processor and
> > +         co-processors.
>
> Add `depends on ARCH_GOOGLE || COMPILE_TEST`, `depends on OF`, and
> `depends on HAS_IOMEM` so this DT-only driver isn't exposed
> unconditionally on all architectures / non-OF configs.

Done in v3.


> > +       bool queue_mode;
> > +
> > +
> double blank line. checkpatch would catch such issues

Removed in v3.


> > +#undef TRACE_INCLUDE_PATH
> > +#define TRACE_INCLUDE_PATH ../drivers/mailbox
>
> Relative to include/trace/define_trace.h, the kernel root is ../../,
> and not ../, right?

Right, ../drivers/mailbox only happened to work because -Iinclude is on
the compiler search path. Fixed to ../../drivers/mailbox in v3.


> > +#include <linux/mfd/syscon.h>
> > +#include <linux/regmap.h>
>
> Aren't <linux/mfd/syscon.h> and <linux/regmap.h> unused? You may need
> to directly include <linux/bits.h>, <linux/device.h> etc

Yes, those were leftovers from the downstream driver. Removed the unused
headers and cleaned up the direct includes in v3.


> > +#define CLIENT_MBA_IP_VER              0x30
> > +#define CLIENT_NUM_MSG_REG             0x34
> ...
> > +#define MBA_IP_INCREMENTAL_VER_MASK    0xffff
>
> Many of these macros are unused. Perhaps more platforms' support is upcoming?

Yes, some are for newer IP versions or the secondary doorbell bank that
aren't supported yet, and were left over from the downstream driver.
Removed the unused macros for now; they can be added back when support
for those features lands.


> > +       int i;
>   nit: `unsigned int i` to match `reqs_completed` (same in
> goog_mba_handle_rx_interrupt).

Done (and in goog_mba_mbox_init() as well).


> > +       struct goog_mba_rx_msg msg = {
> > +               .payload = goog_mbox->rx_buffer,
> > +               .payload_words = goog_mbox->rx_payload_words,
>
> hmm... the payload can be upto 256, right?  If so, it truncates 256 to
> 0 because goog_mba_rx_msg.payload_words is u8. Maybe have a second
> look at all u8 defines.

Right. 256 overflows u8 to 0. Changed payload_words to u16 in both
struct goog_mba_tx_msg and struct goog_mba_rx_msg (those were the only
two u8 fields in the driver), and added a sanity check that the hardware
buffer size is at most 256 words.


> > +       if (goog_mbox->queue_mode) {
> > +               goog_mbox->rx_idx = (goog_mbox->rx_idx + goog_mbox->rx_payload_words) %
> > +                                   goog_mbox->msg_buffer_words;
>
> with this, wouldn't trace_goog_mba_process_q_rx log the NEXT slot's index?

Yes, it should be traced before advancing rx_idx (matching send_data_q).
Fixed in v3.


> > +       if (msg) {
> > +               struct goog_mba_tx_msg *mba_msg = msg;
> > +
> > +               payload_words = mba_msg->payload_words;
> > +               payload = mba_msg->payload;
> > +               is_init = mba_msg->init;
> > +       }
>
> maybe also validate with  if (payload_words && !payload) return -EINVAL;  ?

Done in v3 (along with rejecting the init flag outside queue mode, and
guarding memcpy() in the tracepoints so zero-payload transfers don't
call memcpy(..., NULL, 0)).


> > +       if (goog_mbox->active_chans++ == 0) {
> > +               writel(ENABLE_HOST_AUTO_ACK | CLIENT_IRQ_MASK_MSG_INT | CLIENT_IRQ_MASK_ACK_INT,
> > +                      goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
>
> In queue mode, should we really unmask MSG_INT for TX-only mailboxes?
> or ACK_INT for RX-only mailboxes?
> I would use Gemini-Neon,  you perhaps Plutonium ;) , to enumerate
> various configurations and have a close look at the state-machines.

Right, in queue mode we should only enable ACK_INT (plus
ENABLE_HOST_AUTO_ACK) on TX-only mailboxes and only MSG_INT on RX-only
mailboxes, while keeping both enabled for non-queue mailboxes (which can
be half-duplex or bidirectional doorbells).

Doing a closer walk through the queue-mode state machine also turned up
a few related edge cases that I fixed in v3:
- Mask CLIENT_IRQ_STATUS in goog_mba_isr() to the enabled direction bits
  so a raw status bit for an unused direction is never dispatched (in
  particular, dispatching a spurious MSG_INT on a TX-only queued mailbox
  after chans[0] is freed while another slot is active would dereference
  a NULL chans[0].cl), and bound the queued RX drain loop to one full
  hardware queue per IRQ.
- In goog_mba_handle_tx_interrupt(), take goog_mbox->lock with
  spinlock_irqsave (safe under threadirqs), pop all completed tx_fifo
  entries into a staging array under the same lock acquisition that
  updates goog_mbox->outstanding_msgs (avoiding a window where
  tx_fifo_rd_idx lags outstanding_msgs), and leave
  goog_mbox->outstanding_msgs unchanged if hardware reports an
  unexpectedly larger count.
- Track active channels in a bitmap under goog_mbox->lock so
  goog_mba_shutdown() can reject late sends (including from an in-flight
  ISR's tx_tick()/msg_submit()), clear any in-flight tx_fifo entries
  belonging to the channel being freed, synchronize_irq() if other
  channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- In goog_mba_startup(), when active_chans transitions from 0 to 1,
  fail with -EBUSY if hardware still reports outstanding TX messages,
  reset tx_fifo/tx_idx/rx_idx while the IRQ is disabled, clear any stale
  ACK_INT (leaving MSG_INT intact), and write CLIENT_IRQ_CONFIG.
- In queue mode, write TX init messages at slot 0 (and reject
  overlapping init/regular sends while an init or prior TX message is
  in flight), and add a reset_queue output flag to struct
  goog_mba_rx_msg so clients can reset rx_idx to 0 on a remote reset.


> > +       index = (res.start & 0x1ffff) / 0x1000;
>
> maybe avoid magic constants. Also should this requirement be somehow
> specified in the DT binding?

Taking a closer look at this caught a bug too: masking the translated
physical address with 0x1ffff breaks on MBA instances whose client
region base is not 128 KiB aligned (such as GSA and some Aurora
instances on Laguna). In v3, I read the untranslated child reg offset
via of_property_read_u32_index(np, "reg", 0, ...), divide by a named
CLIENT_REG_STRIDE (0x1000) constant with alignment and global-register
bounds checks, and documented the 0x1000-byte stride and index mapping
in the DT binding.


> > +       ret = devm_request_irq(dev, goog_mbox->irq, goog_mba_isr,
> > +                              IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
> > +                              NULL, goog_mbox);
> > +       if (ret)
> > +               return dev_err_probe(dev, ret, "%pOFP: Failed to request interrupt\n", np);
>
> I think it would be neater to move the irq-request after setting up
> buffers and locks, and just before registering the controller.

Done in v3 (this also ensures devm teardown frees the IRQ before
rx_buffer and tx_fifo).


> > +       if (platform_get_resource(pdev, IORESOURCE_MEM, 1)) {
> > +               mba->global_iomem = devm_platform_ioremap_resource(pdev, 1);
>
> Feels like we can avoid looking up IORESOURCE_MEM index 1 twice

In v3, to address Krzysztof's feedback on the DT binding, the global
register region is now required for google,lga-mailbox-array (we can
make it optional later if/when newer SoCs without global registers are
added). That lets goog_mba_probe() map it in a single
devm_platform_get_and_ioremap_resource(pdev, 1, &global_res) call and
also gives us the size for bounds-checking global register reads.


> > +static struct platform_driver mba = {
>
> How about `goog_mba_driver` instead of generic 'mba', for consistency ?

Done in v3.


> > +#include <linux/types.h>
> > +
>
> a top-level kernel-doc header for structures here?

Added top-level kernel-doc headers for the structs in goog-mba-message.h
(and goog-mba-priv.h) and verified with scripts/kernel-doc -none -Wall.


> > +       /** @payload_words: The number of 32-bit words in the payload. */
> > +       u8 payload_words;
>
> HW and DT bindings allow up to 256 words, but u8 can carry only upto
> 255. similarly in rx_msg.

Changed both to u16 in v3 as noted above.

Thanks for the review! I'll send v3 shortly.

-Doug
