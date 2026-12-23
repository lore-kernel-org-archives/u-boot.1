Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7488606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Xmk/Q/Wp;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vK7cHFbz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A80C60B08;
	Wed, 23 Dec 2026 23:39:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LJFKJ9uTcB84; Wed, 23 Dec 2026 23:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 41355608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069198;
	b=LIZpXT8oXjRNiKNlBj4DrDVv8SJwOJrkQxHvvV4NSMX1arm5XmLR7v/wWY2eqroiDfmu
	 foqAziVFypPFBm7kwf7zQrpKbplg7GLzYcxBFrtGy5oisjBlE6hXvMv3psQGJGkIRboxs
	 8aoUDmmLftV4QbZsEoXVX4IiuuXTW25Hq7DwgtcCizmZpyCkESUZh1D5uwFQ4RECxDnuk
	 3Tb+n1CvD8ADUVJcP0PFRMCakRZcqsXV7L7yGD5b6T4woMiO8OMXpVY4qMtqnMM/hlqDo
	 U2cpVsZ/bm8kKVPFZojCwzRAT0vVN+tMDkIrPQVWpkmUYFxeiF6XsjQKfiPXtt31RhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=85EJLmx0mNTmYj2Xh2U8VjFptLKCFOmJToO+IoaWQVo=;
	b=Tzed+lxYIJykcpFRHJCCAEnvlVwpgwhuqPhw/R0cF89PnOgMwzmvC3fZd6ycaZIg6v0l
	 m4JT8MevdRGZ4KINMO3KH+kUtNeBw+zsRAxKnfjWgsk1DEHyhT2Z2WI8dJWVPFbZgavMN
	 DPIVeUufdKHv/2cPfUyauEqDp2BKT5LNsesg2VOFGGH/8xc0UAj2yUFm7EJHKcOzn+kV2
	 +tH5RiXRz+X4pryNEw/2oHvGuUDmbOxYgOXbBaAzQACOA6ri9vgg3xBK5rsT7bUqbiZxs
	 lGBmXKscLFUivru7ZAlnPERgo94Zn6LpdfI9E3Q2MrM4NvJLO9lTb0w2fzeH8j5M2aA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069198;
	bh=85EJLmx0mNTmYj2Xh2U8VjFptLKCFOmJToO+IoaWQVo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xmk/Q/WpHpo+xn8EnKfMvhNXKq+jiwFaj+yAbfPmjT0X2xHKUvMNEmJnuUaVZSH/a
	 +/+z4sRnl3yainHK3iVq8ObYYmB8ykL/da9wMDm1U0AscxiCFDpac709r0Er26ZYRI
	 cFwXLbdVcY4x2rdJMt8uVGUwi1AqHInyJWbcgrHlcB0JW7B7D8ZzfuKOXSpmJSuUyj
	 NG4TZmq195aDz87UIelyHKelCQ/Ar1VMpBfAsZmcBg4zz8mMnN3YXWdjMagmmeEeuh
	 a8H8NsChCbs7i7sOKkB90EjiadOfdJ4LweyKFJ+m3zzjHF9q8oUZrkxY6pCxs64Nd7
	 LhIKFvO9bZQ7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41355608F0;
	Wed, 23 Dec 2026 23:39:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D87C22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2F1F1400FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BhPHGmB2jAZs for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:39:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 17F464008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=vK7cHFbz
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 17F464008F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:39:51 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jvpPb5NFqz8vnb;
 Thu, 24 Dec 2026 00:39:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798069187;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=85EJLmx0mNTmYj2Xh2U8VjFptLKCFOmJToO+IoaWQVo=;
 b=vK7cHFbzIfGG0e8XL2TwztCbhZOybVD+FZynreQjVaK4zECpYWeSM85bbuVmft6A23+r93
 +0UktNrBcM5DYPKD7qWWjkEWI+yvkzR4EK02X0vEgg3CDrs8t9adNRmhSlI2aGPLFk5JwP
 ES2imP0AtS1ch3sXYnEnLU5H4uC+hvnfbSG1BUI2+ykF9DYonBxBv0rmvnWpAUeoi3k5Gu
 2GkOHhTbcfQMhcArCTE2Uho+IXBe0ZjsOyNlY5AXuc9ajKSTyVL0B751POIm5jCbOGlf/E
 Nrb6VV4P0xAn8qZfbJ9+LpgUEwyhpPRtHHDC8oNELI0KOt8O+93yUnJmBwlVlA==
Message-ID: <feb8ca03-acf1-425f-a241-3a9cf8553941@mailbox.org>
Date: Thu, 24 Dec 2026 00:39:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: U-Boot: xHCI endpoint-index underflow for non-control endpoint 0
 corrupts `out_ctx` (ANT-2026-ZQH2FRHD)
To: Stephan Lipp <Stephan@Adalogics.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Cc: David Korczynski <David@Adalogics.com>,
 Adam Korczynski <Adam@Adalogics.com>,
 Security-cvd <security-cvd@anthropic.com>,
 "bmeng.cn@gmail.com" <bmeng.cn@gmail.com>,
 "trini@konsulko.com" <trini@konsulko.com>
References: <LNXP123MB207553494136FE8DDF982078B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <LNXP123MB207553494136FE8DDF982078B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 78fi34o7nbj9nrrh8obtpb7nunctd8to
X-MBO-RS-ID: 34adee9de4f42275473
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 10:29 AM, Stephan Lipp wrote:
> Hello,
> 
> I want to report an out-of-bounds write in the xHCI host driver: `xhci_get_ep_index()` underflows to `-1` for a non-control endpoint numbered 0, and the resulting negative index is used to write into `virt_dev->eps[]`, landing exactly on `virt_dev->out_ctx`.
> 
> The affected code is `drivers/usb/host/xhci.c`'s endpoint-context setup, reached during ordinary device enumeration (`usb start`). A self-contained reproducer is attached (`ANT-2026-ZQH2FRHD-e2e.zip`); it builds the real upstream `xhci.c` from your repository (pinned at commit `496cb675`) and demonstrates the corruption in one command.
> 
> This issue was found by Anthropic using Claude to study the security of open-source software; I am from Ada Logics and have validated it myself.
> 
> ## Summary
> 
> [`xhci_get_ep_index()`](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/host/xhci.c#L236-L246) computes `(epnum * 2) - (dir_in ? 0 : 1)` for non-control endpoints. A bulk/OUT endpoint with `bEndpointAddress = 0x00` (`epnum = 0`, OUT) yields `(0 * 2) - 1 = -1`. [`common/usb.c`'s descriptor parser](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/common/usb.c#L449-L486) validates descriptor length and endpoint count but never rejects endpoint number 0 on a non-control endpoint, so a malicious device's configuration descriptor reaches `xhci_init_ep_contexts_if()` unfiltered. There, `ep_index = -1` is used to index both a stack array and `virt_dev->eps[]`; by `struct xhci_virt_device` layout, `eps[-1]` aliases `out_ctx`, so the ring-pointer store at the attacker-chosen index overwrites a live device-context pointer with an unrelated heap allocation address.
> 
> A USB enumeration path accepting an unvalidated endpoint-descriptor field as an array index without a lower-bound check is the same trust boundary Linux's `usb_hcd_pci_probe()`-era code and most xHCI stacks defend against; it is a standard adversarial-device boundary, not a corner case.
> 
> ## Location
> 
> - `xhci_get_ep_index()` — underflows to `-1`: [`drivers/usb/host/xhci.c` L236-L246](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/host/xhci.c#L236-L246).
> - `xhci_init_ep_contexts_if()` — indexes `ep_ctx[ep_index]` and `virt_dev->eps[ep_index].ring` with the unchecked index: [`drivers/usb/host/xhci.c` L530-L534](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/host/xhci.c#L530-L534).
> - `usb_parse_config()` — accepts the endpoint descriptor with no endpoint-number-0 rejection: [`common/usb.c` L449-L486](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/common/usb.c#L449-L486).
> - `struct xhci_virt_device` / `struct xhci_virt_ep` — the layout that makes `eps[-1]` alias `out_ctx`: [`include/usb/xhci.h` L1059-L1090](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/include/usb/xhci.h#L1059-L1090).
> - Downstream consumers of the corrupted `out_ctx` (`xhci_configure_endpoints()` and its cache-flush code) are not exercised by this reproducer; I have not re-tested that leg.
> 
> ## Root Cause
> 
> ```c
> struct xhci_virt_ep {
>      struct xhci_ring *ring;   /* 8 bytes */
>      unsigned int ep_state;    /* 4 bytes, padded to 16 */
> };
> struct xhci_virt_device {
>      struct usb_device *udev;
>      struct xhci_container_ctx *out_ctx;  /* offset 8 */
>      struct xhci_container_ctx *in_ctx;   /* offset 16 */
>      struct xhci_virt_ep eps[31];         /* eps[0] at offset 24 */
> };
> /* eps[-1] = offset 24 - 16 = offset 8 = out_ctx.
>   * ring is eps[]'s first member, so eps[-1].ring IS out_ctx. */
> ```
> 
> `xhci_get_ep_index()` has no lower-bound check on its result, and neither `usb_parse_config()` nor the xHCI path validates `ep_index` before using it to index `ep_ctx[]` (stack) and `virt_dev->eps[]` (heap). `xhci_get_ep_ctx()` does not fault on the bad index either (`(unsigned int)-1` happens to wrap into a valid `in_ctx` offset), so execution reaches the `eps[-1].ring` store and overwrites `out_ctx` with a freshly allocated `xhci_ring*`.
> 
> ## Impact
> 
> Attacker-controlled overwrite of `virt_dev->out_ctx`, a live device-context pointer later dereferenced by `xhci_configure_endpoints()` and cache-flush code as an `xhci_container_ctx`. I have not re-tested that downstream dereference, but given the confirmed pointer-size overwrite with an attacker-influenced value, type confusion / further memory corruption there is the expected consequence, not a speculative one.
> 
> Precondition: a device with `CONFIG_USB_XHCI_HCD=y` enumerating a malicious USB device over a physical USB port; no other attacker capability is required. I leave the final severity to you.
> 
> ## Reachability / Scope
> 
> Default enumeration path (`usb start`), no non-default option needed on the target side; the only precondition is physical access to an xHCI-backed USB port and `CONFIG_USB_XHCI_HCD=y`, which 339 of the in-tree `configs/*_defconfig` files enable.
> 
> Reproduced at `496cb675` (current `main`); `origin/HEAD` has since advanced to `b7a17dff`, but `drivers/usb/host/xhci.c`, `include/usb/xhci.h` and `common/usb.c` are byte-identical between the two commits, so this reproduction applies unchanged to current `main`.
> 
> Suggested hardening: reject a non-control endpoint descriptor with endpoint number 0 during descriptor parsing in `common/usb.c`, and/or have `xhci_get_ep_index()` signal an error (rather than an unsigned wraparound) that callers check before using the index.
> 
> ## Validated Evidence
> 
> Reproducer build at the pinned commit (ASan, clang-20, `-O1`), real unmodified `xhci.c`, real static `xhci_init_ep_contexts_if()`:
> 
> ```console
> ==== ATTACK   ep0 OUT (bEndpointAddress=0x00) ====
> xhci_get_ep_index()     = -1 (signed)  /  4294967295 (unsigned)
> &virt_dev->out_ctx      = 0x70931e1e0088
> &virt_dev->eps[-1].ring   = 0x70931e1e0088
>    --> eps[-1].ring ALIASES out_ctx (same address)
> out_ctx BEFORE call     = 0x6f631e1e0040  (sentinel)
> out_ctx AFTER  call     = 0x6f731e1e0050
>    --> CORRUPTED: out_ctx overwritten by eps[-1].ring
> 
> ==== CONTROL  ep1 IN (bEndpointAddress=0x81) ====
> xhci_get_ep_index()     = 2 (signed)  /  2 (unsigned)
> out_ctx BEFORE call     = 0x79645ebe0040  (sentinel)
> out_ctx AFTER  call     = 0x79645ebe0040
>    --> out_ctx intact (no corruption)
> ```
> 
> No ASan report is produced, by design: the `eps[-1].ring` write is an in-struct overlap onto `out_ctx` inside the same heap allocation, not a redzone crossing, so ASan cannot flag it. The corruption is proven instead by address identity (`&eps[-1].ring == &out_ctx`) and the before/after `out_ctx` value, with a benign control endpoint (ep1 IN, `ep_index = 2`) left intact in the same run to isolate the cause.
> 
> ## Reproducer (attached: `ANT-2026-ZQH2FRHD-e2e.zip`)
> 
> ```console
> unzip ANT-2026-ZQH2FRHD-e2e.zip && cd ANT-2026-ZQH2FRHD
> docker build -t ant-2026-zqh2frhd reproducer/
> docker run --rm ant-2026-zqh2frhd
> ```
> 
> U-Boot ships no xHCI sandbox/emulation backend, so a plugged-device repro through the sandbox USB host is not possible. The reproducer instead `#include`s the real, unmodified `drivers/usb/host/xhci.c` translation unit and calls its real static `xhci_init_ep_contexts_if()` directly with an attacker-shaped endpoint descriptor; neither `xhci_get_ep_index()` nor the indexing site is transcribed. Off-path symbols in other translation units (DM glue, ring/command-queue helpers not on this call path) are stubbed only so the harness links; none of them influence the computed index or the observed overwrite.
> 
> ## Credit, Disclosure and OSS Scanner
> 
> Found by Anthropic using Claude to study the security of open-source software, validated manually by Ada Logics.

Frankly, the actual message in this report could be written in 5 lines 
of text tops -- "validate non-control endpoint to be non-zero in 
function something(), else bad things happen" -- this is basically all 
that this wall of text tells me, the rest is fluff. I almost decided to 
ignore this whole email, because this report is about as appealing to 
read as is reading spam. Keep in mind, that the receiving end of reports 
like these has limited capacity, and the more you pad the reports with 
fluff, the more of that capacity you waste, and the less likely it is 
these reports will ever be handled.

An actual attempt at a bugfix would be far more welcome than a wall of 
text like this.

> This disclosure follows Anthropic's coordinated vulnerability disclosure policy (https://www.anthropic.com/coordinated-vulnerability-disclosure, 90-day).

You sent this to a public list, so any 90-day disclosure period is not 
applicable, sigh ...

Does something like this fix your problem (compile-tested only) ?

"
diff --git a/common/usb.c b/common/usb.c
index 6a4ad346f4b..b395c7164ce 100644
--- a/common/usb.c
+++ b/common/usb.c
@@ -462,6 +462,13 @@ static int usb_parse_config(struct usb_device *dev,
  				puts("Endpoint descriptor out of order!\n");
  				break;
  			}
+			const struct usb_endpoint_descriptor *ep =
+				(const struct usb_endpoint_descriptor *)head;
+			if (!usb_endpoint_xfer_control(ep) && !usb_endpoint_num(ep)) {
+				puts("Non-control endpoint is zero!\n");
+				break;
+			}
+
  			epno = dev->config.if_desc[ifno].no_of_ep;
  			if_desc = &dev->config.if_desc[ifno];
  			if (epno >= USB_MAXENDPOINTS) {
"
