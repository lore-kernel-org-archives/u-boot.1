Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9495F606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xbucYBbP;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=nvz50A8d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DCB2406BC;
	Mon, 14 Dec 2026 17:21:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w1pWNWM160f8; Mon, 14 Dec 2026 17:21:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 00769406A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268910;
	b=j/YYYhfFSce2o2gW4wQbE1CM1Uoutp/ARXzDQMAtFVtBN9ddO67F30fWjnh+EApzHE26
	 ZycXiifRnxdzDlg+iebS4Np51L/C8tm1m6iq86YZTQzfclY31xpV4sO11c0O7f7c53+Ef
	 pNWQcIncpHAKVxbWMwa8xiZzJIj5E+HiQ76sGt0udGLHtB95QKmwleAnmcnTYAyHu0kXE
	 GLH9xFSeix0at17ebbVW1Q6XpjwZXLqPtCRL0bqtpt4GewuT5CelW0v/swP796kcZKDT7
	 eB4QaNtoZRRT54kM12x+ibt7rnBziiPYRmCv3ZtMT7ha/PV/rYCT3aTLmEWHTS/X6/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eZXOr3WVI0hz0PZfMt/4GtXytHxMRdHAZptOU9OC4X4=;
	b=gCYlJNmqdVRTEjH/vnCk9Y2gUrbVbivJtljXjvGLjFU+ABg8uP13CB85tlt6PypQzgt4
	 5YZgNrDw923UPAK6tOd9plNi3F4eI/TAfpRF8ty9fj5xDa0p7nr+pYREsJerwB2NKU73e
	 ejZHjLI5z/fPzALzMTsCOfwoXqhvaFVYBUpCQiFA8Y8k87GH2HwmIFZnXUu6V2ToH2xPv
	 fpyRitU70Kv2R7ui6UZU84uw7e3+QwA9VKcs6XS1iHnLnWfovu7NQGWfe+UAr+YI1fo2o
	 hdd0PVJzxx3U8+b3kUWTbJl9ypCTWNtK8cQbdNbrSWGJBoibIfxm9aAsKiZDmFW4HkQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268910;
	bh=eZXOr3WVI0hz0PZfMt/4GtXytHxMRdHAZptOU9OC4X4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xbucYBbPVFE2aMa+4uotOFab0o2nd9wO+/UUQL2rohmOfTeQ+Ct+wPuwbdt4pQDQt
	 0HoktTAsq7Vm6N8DCDwPVwj14NIro4priU2us1HSgKthQgoaq5nrTJCX2zRTcysXgE
	 LwghLsWhWLt9AJvanoZYVaSsuy99WevIE7Wq96E0tOdkvkwbC9DeqRjk/ILdWPKLrX
	 gdAbvVWSEl5F+WMijizg+OX5UIKHZMHAuHMS/4z0TG9j1kEwwpLtlt2c/SPGsynrRb
	 HK+UJ7pJYGpMiwwv1u20j+0ZPHev9ZDvZ0jiP4MQv8V9NkSpQajpkjt0q/LbsUiAPr
	 Cig1wgbxRzL0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00769406A2;
	Mon, 14 Dec 2026 17:21:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C48B6D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:21:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BF500605EC
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:21:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ohqIBvun6bUP for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:21:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C1E80605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:d548::8fad"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:d548::8fad; helo=smtp-8fad.mail.infomaniak.ch;
 envelope-from=u-boot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=nvz50A8d
Received: from smtp-8fad.mail.infomaniak.ch (smtp-8fad.mail.infomaniak.ch
 [IPv6:2001:1600:19:d548::8fad])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C1E80605EB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:21:45 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jp6RW6rFPzff2;
 Mon, 14 Dec 2026 18:21:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797268903;
 bh=eZXOr3WVI0hz0PZfMt/4GtXytHxMRdHAZptOU9OC4X4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=nvz50A8d0sbewdOaxHeMlDLOFtyDoYwcNoPYwODcKAL0GAqbCyWJOxce+gHaQFwv7
 FWbnRmMRHxXC0FGSsc6+SvP4ybkIt7CY8MUUhS+4E7VDKP0+gMeZXoOTOdiF/WMeUd
 NMffiGb51ZAM94VJXjl/DqxrYBteb8aZTFC+ofw8NF/2wj4Ze7iBNjq2KBGmF7nu9R
 RAs6JUJ6uaOT4Z+By3IQ1KBHLb40fHSUAuUuAKKbEFu4QPIAgavZMSMFmuErQSyY0m
 NTfRZ/z5nC65XR149lWEDp5FFpXtKIDoQwdb72/mihVz2FvlH9jRCdN79CmXLydSxu
 bgXSACz3ASsPg==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jp6RV56Jvzg9Z; Mon, 14 Dec 2026 18:21:42 +0100 (CET)
Message-ID: <46710b2e-a87d-48cd-832d-8389af663dcc@0leil.net>
Date: Mon, 14 Dec 2026 18:21:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: rawnand: rockchip_nfc: size the page buffer for data
 and OOB
To: =?UTF-8?B?WWFsw6fEsW4gQ2Fu?= <ylcncn@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Kever Yang <kever.yang@rock-chips.com>, Tom Rini <trini@konsulko.com>
References: <20261030073713.164596-1-ylcncn@gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <20261030073713.164596-1-ylcncn@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yalçın,

On 10/30/26 8:37 AM, Yalçın Can wrote:
> The page buffer holds a whole raw page, data plus OOB, but was allocated
> with NFC_MAX_PAGE_SIZE only. With a 16 KiB page and 1280 bytes of OOB
> (Hynix H27UCG8T2BTR) the raw accesses run past it and corrupt the heap.
> 
> Also refuse an ECC layout with more ECC bytes than the eccpos[] array holds
> (CONFIG_SYS_NAND_MAX_ECCPOS) instead of overflowing it.
> 

issue: separate logic changes should be in separate commits.

Please have a separate commit for adding a range check and another one 
for increasing the size of page_buf.

> Tested on an MK808B (RK3066) with H27UCG8T2BTR: nand read/write/erase, UBI.
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Yalçın Can <ylcncn@gmail.com>
> ---
>   drivers/mtd/nand/raw/rockchip_nfc.c | 9 ++++++++-
>   1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mtd/nand/raw/rockchip_nfc.c b/drivers/mtd/nand/raw/rockchip_nfc.c
> index c134045d..d6d49692 100644
> --- a/drivers/mtd/nand/raw/rockchip_nfc.c
> +++ b/drivers/mtd/nand/raw/rockchip_nfc.c
> @@ -880,6 +880,12 @@ static int rk_nfc_ecc_init(struct rk_nfc *nfc, struct nand_chip *chip)
>   		return -ENOMEM;
>   
>   	ecc->layout->eccbytes = ecc->bytes * ecc->steps;
> +	if (ecc->layout->eccbytes > MTD_MAX_ECCPOS_ENTRIES_LARGE) {
> +		dev_err(nfc->dev, "%u ECC bytes per page exceed CONFIG_SYS_NAND_MAX_ECCPOS (%u)\n",
> +			ecc->layout->eccbytes, MTD_MAX_ECCPOS_ENTRIES_LARGE);

issue: too verbose

Just say

Unsupported %u ECC bytes per page

The max number of entries is known at build time so easy to debug and 
doesn't warrant more info.


> +		kfree(ecc->layout);
> +		return -EINVAL;
> +	}
>   
>   	for (i = 0; i < ecc->layout->eccbytes; i++)
>   		ecc->layout->eccpos[i] = rknand->metadata_size + i;
> @@ -991,7 +997,8 @@ static int rk_nfc_nand_chip_init(ofnode node, struct rk_nfc *nfc, int devnum)
>   	rknand->boot_ecc = ret ? ecc->strength : tmp;
>   
>   	if (!nfc->page_buf) {
> -		nfc->page_buf = kzalloc(NFC_MAX_PAGE_SIZE, GFP_KERNEL);
> +		/* holds a whole raw page: data + OOB (16 KiB + 1280 on H27UCG8T2BTR) */
> +		nfc->page_buf = kzalloc(NFC_MAX_PAGE_SIZE + NFC_MAX_OOB_SIZE, GFP_KERNEL);

I need help here because I know nothing about NAND/MTD in general. Here, 
I believe this is required because of

rk_nfc_read_buf(mtd, nfc->page_buf, mtd->writesize + mtd->oobsize);

and

memset(nfc->page_buf, 0xff, mtd->writesize + mtd->oobsize);
rk_nfc_write_buf(mtd, buf, mtd->writesize + mtd->oobsize);

Though I'm not sure whether I understood correctly.
Then, my question is pretty simple, are we really supposed to use 
page_buf for storing the oob data as well? We do have oob_buf after all, 
which is of size NFC_MAX_OOB_SIZE, so I would think that maybe we're 
supposed to use that to store the oob data instead of expending page_buf 
to encompass more than its name suggests? I'm not sure what the 
differences between read_page_raw() and read_page() callbacks are 
supposed to be, but can't we just have the same implementation and just 
verify the ECC in read_page()?

Cheers,
Quentin
