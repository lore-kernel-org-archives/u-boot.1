Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DC8606A683
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=if57brDI;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=E5lcVWQt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 363DD4069C;
	Thu, 31 Dec 2026 03:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hn8QhI_mnP5f; Thu, 31 Dec 2026 03:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C3B6D40627
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689311;
	b=kIB3B2HMpoAADLIioqzOwvCuo2Ja9haL0I4yeSvnlAQK610QyFFljlRqZ1m5vyLq1v9h
	 WYP3lyay3wuxfyYpQ6wfys9jTsxt07VUdnxjNpjDF9Sh1yP+F8v4GlZ5tPyAeYh2m+VPx
	 9vYr5Hl+qF8HR7SAexuQOZq408GIgWHT4HrjfkeCQll1KggzKjqt4aiwzbIWxwpr17A5b
	 xSHCuxQs4UvSYoC6Sa/KO5NmCOQ7B0GJ7cz/t6XkQRF/lfeFwtoErqC2L5hlspkULTnxU
	 rlVL+y8qpkSqEUsmuXCkbbyp9oBkYjy1xprvAendKrC2kH6PvBJ4eDHHoTkTdjSPK6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Az6hQf8FndEpZZVGI/6Ah9WgZWX4f5yTmunS7uOXFNo=;
	b=kd6IY1OsedcmacY4Z3N63zCXqUQH42Z4OOrlw5ErcgGjUQoFfx7EP7bs2v6BDqueOt83
	 wFsVcTVvcZfAwFCdJknPLDmpkFlgkriHOQtYpEJDyfJQFOWXIgo5DGMuH6A+1zHh2aCsm
	 y/yXWugaVI8tgwZcPBBqJKFKHPHGbbIxw+lm6/xJSbmw3gKyAserErvrpvHglm8o3Z3Ng
	 5Qo7GJORC/KWTAwojagAXbzZ8fFL8Udm68GyyK1u1O9snUxLlkVobe+HTA2dQRkZoFqqu
	 6yCF0FT0RkqmwY4+3KpZHEttdPZq+5hdfn9lJ95IFxlWVJftB4uNkxGXptFv029KEdQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689310;
	bh=Az6hQf8FndEpZZVGI/6Ah9WgZWX4f5yTmunS7uOXFNo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=if57brDIjPgyCZN0zYHo/0MMrXEGfi07ch/cWa+oKg2swE9t06phUj9LJ3ijyZRqG
	 wXvroafh65V4FjHHa3NTyx94aNpbdUeFWfsWgr9Wi7v8+lVmNGNWY2v8F9EI62qgND
	 K4vqs+BrScTppVtleP6VosgneJ7V5qIVe1Afrctx5uk9+Rc0bo3cHn1KJrG3BQsTxw
	 vJ8AhYEddX4+XuQG7VUU+LgZxHPaw0e7kdBJRk+WhTK0rHm8rMulnnFakfcbHEgXdq
	 SD0xrKzDmAZDL4ovOZNJr3V6JqByOKehR+gMdFL9NK3PK1bBgff/L6cscycRQzjXxh
	 Gz880/nP9sDCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3B6D40627;
	Thu, 31 Dec 2026 03:55:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5DF75D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 43F6F40149
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ieyECzUl-8B for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 51EC84007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=E5lcVWQt
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 51EC84007C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k0CkT4jqQzMlvJ;
 Thu, 31 Dec 2026 04:54:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689281;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Az6hQf8FndEpZZVGI/6Ah9WgZWX4f5yTmunS7uOXFNo=;
 b=E5lcVWQt13m5ImMCicMpgvyk6MhZWFQhoA/QKylzDp73yhRC5r4EyZGaJTsBtIJ4Xo3tvg
 D15xvQAT/AtuN8Js9hx/5qTLoBw5uv1unM7hcqpWpkBQv6zwLVnst3rYkRfJzwOjAiRU4H
 zKq5C1pefwmAqRBJqCN89r17SZR0wWifLRfSytP07/GI1L5cYV37TS9AEY1YKJf00vBoi3
 099WrwJYMb6lMPe2Uezhwe6YQJCCa1U0s7KOQIpB/1i7WqkQ1uop8PRk+P1u7OFzQ+3RCw
 zNBtdu2ksCF4qP0RRuhFdnjeIpsw+rcBP2QAIMxBWuUkMeGYYIA2njxBJeQAAw==
Message-ID: <506eee4d-65fd-4b26-a6ec-fd56009e1268@mailbox.org>
Date: Wed, 30 Dec 2026 00:27:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] usb: storage: support USB drives above 2 TiB
To: Shi Liang <dolphine1209@gmail.com>, u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org, trini@konsulko.com
References: <20261229213759.1293377-1-dolphine1209@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229213759.1293377-1-dolphine1209@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: cefd069ddfc27b38005
X-MBO-RS-META: 5e1qm1h88ukiuhqoidpawn3o7ex7dx18
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USB_DRIVES,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:37 PM, Shi Liang wrote:
> READ CAPACITY(10), READ(10) and WRITE(10) use 32-bit LBAs. With
> 512-byte logical blocks, these commands cannot address the part of
> a USB disk beyond 2 TiB.
> 
> When READ CAPACITY(10) returns 0xffffffff, use READ CAPACITY(16)
> if CONFIG_SYS_64BIT_LBA is enabled. Otherwise reject the disk. Reject
> invalid capacities instead of assuming a floppy geometry on failure.
> 
> Use READ(16) and WRITE(16) for transfers that start above or cross
> the 32-bit LBA boundary. Keep the 10-byte commands for transfers
> that fit, including those on large disks. Restrict 16-byte commands
> to bulk-only devices that can accept them.
> 
> Use IS_ENABLED() so the compiler checks the 16-byte command helpers
> in both configurations and can discard them on builds without
> 64-bit LBA support.
> 
> On ARM32 QEMU with USB storage enabled (GCC 15.2.0, -Os), u-boot.bin
> grows by 184 bytes with CONFIG_SYS_64BIT_LBA disabled and 688 bytes
> with it enabled, compared with the unpatched build.
> 
> Signed-off-by: Shi Liang <dolphine1209@gmail.com>
> ---
> Changes in v3:
> - Gate 16-byte commands with IS_ENABLED(CONFIG_SYS_64BIT_LBA).
> - Share the range check between reads and writes and avoid overflow.
> - Reduce u-boot.bin size compared with v2 by 440 bytes with
>    CONFIG_SYS_64BIT_LBA disabled and 64 bytes with it enabled on ARM32 QEMU.
> 
> Changes in v2:
> - Replace preprocessor guards with a capacity check against lbaint_t.
> - Remove redundant range checks in usb_read_10() and usb_write_10().
> - Drop the floppy geometry fallback on READ CAPACITY(10) failure.
> 
>   common/usb_storage.c | 143 +++++++++++++++++++++++++++++++++++++++++++--------
>   1 file changed, 121 insertions(+), 22 deletions(-)
> 
> diff --git a/common/usb_storage.c b/common/usb_storage.c
> index ac331f1c1b0..59fc44e1c65 100644
> --- a/common/usb_storage.c
> +++ b/common/usb_storage.c
> @@ -59,7 +59,7 @@
>   static const unsigned char us_direction[256/8] = {
>   	0x28, 0x81, 0x14, 0x14, 0x20, 0x01, 0x90, 0x77,
>   	0x0C, 0x20, 0x00, 0x04, 0x00, 0x00, 0x00, 0x00,
> -	0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x01,
> +	0x00, 0x01, 0x00, 0x40, 0x00, 0x01, 0x00, 0x01,
>   	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
>   };
>   #define US_DIRECTION(x) ((us_direction[x>>3] >> (x & 7)) & 1)
> @@ -1079,8 +1079,33 @@ static int usb_read_capacity(struct scsi_cmd *srb, struct us_data *ss)
>   	return -1;
>   }
>   
> +static int usb_read_capacity_16(struct scsi_cmd *srb, struct us_data *ss)
> +{
> +	int retry = 3;
> +
> +	if (ss->cmd12 || ss->protocol != US_PR_BULK)
> +		return -1;
> +
> +	do {
> +		memset(srb->cmd, 0, sizeof(srb->cmd));
> +		memset(srb->pdata, 0, 32);
> +
> +		srb->cmd[0] = 0x9e;

SCSI_RD_CAPAC16

> +		srb->cmd[1] = 0x10;

Do we have a macro for this ^ ?

> +		srb->cmd[13] = 32;

What is this ^ ?

> +		srb->datalen = 32;
> +		srb->cmdlen = 16;
> +
> +		if (ss->transport(srb, ss) == USB_STOR_TRANSPORT_GOOD)
> +			return 0;
> +	} while (retry--);
> +
> +	return -1;
> +}
> +
>   static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
> -		       unsigned long start, unsigned short blocks)
> +		       lbaint_t start, unsigned short blocks)

It would be good to extract these preparatory changes (type changes, 
debug print adjustments) into a separate preparatory patches, so the 
actual longer capacity change is the only remaining change in the final 
patch which implements it.

>   {
>   	memset(&srb->cmd[0], 0, 12);
>   	srb->cmd[0] = SCSI_READ10;
> @@ -1092,12 +1117,12 @@ static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
>   	srb->cmd[7] = ((unsigned char) (blocks >> 8)) & 0xff;
>   	srb->cmd[8] = (unsigned char) blocks & 0xff;
>   	srb->cmdlen = ss->cmd12 ? 12 : 10;
> -	debug("read10: start %lx blocks %x\n", start, blocks);
> +	debug("read10: start " LBAF " blocks %x\n", start, blocks);

The churn makes the code harder to review.

>   	return ss->transport(srb, ss);
>   }
>   
>   static int usb_write_10(struct scsi_cmd *srb, struct us_data *ss,
> -			unsigned long start, unsigned short blocks)
> +			lbaint_t start, unsigned short blocks)
>   {
>   	memset(&srb->cmd[0], 0, 12);
>   	srb->cmd[0] = SCSI_WRITE10;
> @@ -1109,10 +1134,62 @@ static int usb_write_10(struct scsi_cmd *srb, struct us_data *ss,
>   	srb->cmd[7] = ((unsigned char) (blocks >> 8)) & 0xff;
>   	srb->cmd[8] = (unsigned char) blocks & 0xff;
>   	srb->cmdlen = ss->cmd12 ? 12 : 10;
> -	debug("write10: start %lx blocks %x\n", start, blocks);
> +	debug("write10: start " LBAF " blocks %x\n", start, blocks);
>   	return ss->transport(srb, ss);
>   }
>   
> +static int usb_rw_16(struct scsi_cmd *srb, struct us_data *ss,
> +		     lbaint_t start, unsigned short blocks, bool write)

Would it make sense to deduplicate usb_{read,write}_10() first , in a 
preparatory patch ?

> +{
> +	u64 lba = (u64)start;
> +	int i;
> +
> +	if (ss->cmd12 || ss->protocol != US_PR_BULK)
> +		return USB_STOR_TRANSPORT_FAILED;
> +
> +	memset(srb->cmd, 0, sizeof(srb->cmd));
> +
> +	/* READ(16) = 0x88, WRITE(16) = 0x8a */
> +	srb->cmd[0] = write ? 0x8a : 0x88;

Please update include/scsi.h SCSI_READ16 to 0x88 (and check whether this 
won't break drivers/ata/ahci.c and drivers/scsi/scsi.c), then use the 
macro here.

> +	/* 64-bit logical block address */
> +	for (i = 0; i < 8; i++)
> +		srb->cmd[2 + i] = (u8)(lba >> (56 - 8 * i));

Does put_unaligned_le64() work ?

> +	/* 32-bit transfer length (currently limited to 16 bits by blocks) */
> +	srb->cmd[10] = 0;
> +	srb->cmd[11] = 0;
> +	srb->cmd[12] = (u8)(blocks >> 8);
> +	srb->cmd[13] = (u8)blocks;
> +
> +	srb->cmdlen = 16;
> +
> +	debug("rw16: start " LBAF " blocks %x write %d\n",
> +	      start, blocks, write);
> +
> +	return ss->transport(srb, ss);
> +}
> +
> +static int usb_rw_blocks(struct scsi_cmd *srb, struct us_data *ss,
> +			 lbaint_t start, unsigned short blocks, bool write)
> +{
> +	if (!blocks)
> +		return USB_STOR_TRANSPORT_FAILED;
> +
> +	/* Check the last LBA without overflowing start + blocks - 1. */
> +	if (start > 0xffffffffU - (blocks - 1)) {

Does if (upper_32_bits(start + blocks - 1)) { .. } work ?

> +		if (!IS_ENABLED(CONFIG_SYS_64BIT_LBA))
> +			return USB_STOR_TRANSPORT_FAILED;
> +
> +		return usb_rw_16(srb, ss, start, blocks, write);
> +	}
> +
> +	if (write)
> +		return usb_write_10(srb, ss, start, blocks);
> +
> +	return usb_read_10(srb, ss, start, blocks);
> +}
> +
>   #ifdef CONFIG_USB_BIN_FIXUP
>   /*
>    * Some USB storage devices queried for SCSI identification data respond with
> @@ -1195,7 +1272,7 @@ retry_it:
>   			usb_show_progress();
>   		srb->datalen = block_dev->blksz * smallblks;
>   		srb->pdata = (unsigned char *)buf_addr;
> -		if (usb_read_10(srb, ss, start, smallblks)) {
> +		if (usb_rw_blocks(srb, ss, start, smallblks, false)) {

Please see my comment about the preparatory changes in separate patches 
above.

[...]

The whole patch looks generally good, it only needs a bit of clean up to 
make it easier to review.

Thank you.
