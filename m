Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC0F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 02:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pIFvsoea;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=FQfFDLNY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C44060B49;
	Thu, 17 Dec 2026 02:48:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bukUKsxnF-4R; Thu, 17 Dec 2026 02:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8042F60884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797475715;
	b=mGsIAM42X7oIgbt9lD1nESoljVn13b7jrdeG6UX36jlYXLG0ZZLQH5A7n31xgRwJun0i
	 r0JY+WqqTWiu0N+vB6PZ1x9SkQzwUYDwGaWujK2oH17QS0bd/yZRojoNqHLnNwUS+E7JK
	 l7VQHxQ3NpjbApVs8RHL0R/W5JN6HrEw8voCnNLa5uGqK1tQzQOmWKiXNPRc1Z7A5x21N
	 v988oUYEPNCEOg9s2dDRvn4YwzbRWYLVN30RU7C7/6U3KYnuCcd4Mj6IdoAo7pyPMs+HW
	 q7asbbB5tjw331FK4mpxwdB4OLeujysm7qj3TzjpZmd+Ui6X/4H8iiloLyUniAj6Oyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797475715;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7GFjCyvYGLZHbxbAratd/MnD7y2zNlh5BnDJLjyo5h8=;
	b=ebciUSl7K2dfHGO+ZtYnXORPmnjxYyuGWWZT+PfDRhEgKcgVK0JeB6ytFE7084nf2IyQ
	 60KhMkl1VBHxJp/PBrUC091r45pyMmqkj5XjhNiN3khxwTIwZxWDdispIg66DFsSiIXg0
	 wUHESe/Lx/+Gp4+tgnuq+wUkEQToAOoLdu5jtBytePXF5VOkAxjmdioGdr3ezZ8p/oz4U
	 fW+RYc8bTbT97a4pp7Oxp5BNqSP91oD0Amy2DGNspO4Pcm/tFyNZ4/IgIzdEzs0zRJQJU
	 cw5bjqpUdXX44xWvqNAtS6X/L9R9FckU4xEW/2SuTLIOkFJ75Vuyqi9bwu5RwlQFUMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797475715;
	bh=7GFjCyvYGLZHbxbAratd/MnD7y2zNlh5BnDJLjyo5h8=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pIFvsoeaWeuAPDgcsarpoZSCKU6p0XWUwk7m+NeAHycmAHw/jimPRXZJNOqSvBlWl
	 WLHotTK+3i+mEmE3tldV/NSLLxJI3APU381D3WxvOiNM6b8GeTey8uUhPYGQWFiHE5
	 wBzJjJHLJvOUkLwJw6D7Dq0PaMIGoXhapZovesi38inL8K6gEWx0+ngDgiVsKJn1XE
	 /TmW4yZu9Q8kErJGeT4ocUvVIOEaVwJ727FhTgsz7MEptgjNQTjWt7J3wZPzyWu5ip
	 FkDt1sl8YrB/rE2gAvwjJeFBGlj26Ky8H/9GGMo9YJSMJlYU3xezdm7laQPgsbcfNd
	 bv4FoL+sA4UeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8042F60884;
	Thu, 17 Dec 2026 02:48:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 06327169
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:48:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DFFE58128E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YEgCz9aWxeqd for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 02:48:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 65F6481253
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=FQfFDLNY
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65F6481253
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:48:30 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=FQfFDLNY7KYJi3zIUpTZILB1mVUCx0mJYqgVv8aF9E0FwzM+HD7/ksNoFQLlWJ25kRUcCZeWgjZi2JmJfrlBM4s6jc2Oaml/CjYsn2WNEnnbVVRHxzQw9sflEzqn7EJbqL7Krnw8TA5+iLke0Zg9mrZbNrv5ZtSFnGfUpv1AJMM=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=7GFjCyvYGLZHbxbAratd/MnD7y2zNlh5BnDJLjyo5h8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797475673366677.2564930335262;
 Wed, 16 Dec 2026 18:47:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 10:47:47 +0800
Message-Id: <DNMNY23EO21H.3CMSQZW8JL7Q4@pigmoral.tech>
To: "Yixun Lan" <dlan@kernel.org>, "Junhui Liu" <junhui.liu@pigmoral.tech>
Cc: "Yao Zi" <me@ziyao.cc>, "Mayuresh Chitale" <mchitale@ventanamicro.com>,
 "Leo Yu-Chi Liang" <ycliang@andestech.com>,
 <u-boot@lists.u-boot-project.org>, "Tim Ouyang" <tim609@andestech.com>,
 "Leo Liang" <leo.liang@sifive.com>, "Tom Rini" <trini@konsulko.com>,
 "Michal Simek" <michal.simek@amd.com>, "Nikita Shubin"
 <nikita.shubin@maquefel.me>, "Guillaume La Roque" <glaroque@baylibre.com>,
 "E Shattow" <e@freeshell.de>
Subject: Re: [PATCH 5/6] riscv: spacemit: k3: Read serial number from TLV
 EEPROM
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
X-Mailer: aerc 0.22.0
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
 <20261216-k3-fastboot-v1-5-52556f105a5f@pigmoral.tech>
 <20261216131248-GKD284469@kernel.org>
In-Reply-To: <20261216131248-GKD284469@kernel.org>
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

On Wed Dec 16, 2026 at 9:12 PM CST, Yixun Lan wrote:
> Hi Juhui,
>
> On 13:09 Wed 16 Dec     , Junhui Liu wrote:
>> Read the board serial number from the ONIE TLV EEPROM so USB gadget and
>> fastboot report a valid device serial number in both SPL and U-Boot
>> proper.
>>
> Does this mean it will actually show a valid serial number instead of
> the string of "???????", and it shouldn't affect fastboot functionality
> even without this patch? I think would be great to mention..

Yes. Without this patch, fastboot still works when a single device is
connected, but `fastboot devices` reports "????????????":

  $ fastboot devices
  ????????????     Android Fastboot

With this patch, it reports the actual serial number from the EEPROM
(which also allows selecting a specific board with `fastboot -s` when
multiple devices are attached):

  $ fastboot devices
  HW3MPK3161280107     Android Fastboot

I can update the commit message to mention this.

Best regards,
Junhui Liu

> =20
>> Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
>> ---
>>  board/spacemit/k3/Makefile |  6 +++++-
>>  board/spacemit/k3/board.c  | 17 +++++++++++++++++
>>  board/spacemit/k3/spl.c    | 27 +++++++++++++++++++++------
>>  3 files changed, 43 insertions(+), 7 deletions(-)
>>=20
>> diff --git a/board/spacemit/k3/Makefile b/board/spacemit/k3/Makefile
>> index 67f30a40e6c..f0345d11290 100644
>> --- a/board/spacemit/k3/Makefile
>> +++ b/board/spacemit/k3/Makefile
>> @@ -2,4 +2,8 @@
>>  #
>>  # Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
>> =20
>> -obj-$(CONFIG_SPL_BUILD) +=3D spl.o
>> +ifdef CONFIG_SPL_BUILD
>> +obj-y +=3D spl.o
>> +else
>> +obj-y +=3D board.o
>> +endif
>> diff --git a/board/spacemit/k3/board.c b/board/spacemit/k3/board.c
>> new file mode 100644
>> index 00000000000..d9073926133
>> --- /dev/null
>> +++ b/board/spacemit/k3/board.c
>> @@ -0,0 +1,17 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +/*
>> + * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
>> + */
>> +
>> +#include <event.h>
>> +#include <init.h>
>> +
>> +static int settings_r(void)
>> +{
>> +	if (IS_ENABLED(CONFIG_CMD_TLV_EEPROM))
>> +		serial_read_from_eeprom(0);
>> +
>> +	return 0;
>> +}
>> +
>> +EVENT_SPY_SIMPLE(EVT_SETTINGS_R, settings_r);
>> diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
>> index 1022a39a8ea..236ac162d72 100644
>> --- a/board/spacemit/k3/spl.c
>> +++ b/board/spacemit/k3/spl.c
>> @@ -12,6 +12,7 @@
>>  #include <dm/uclass.h>
>>  #include <errno.h>
>>  #include <fdt_support.h>
>> +#include <g_dnl.h>
>>  #include <linux/bitops.h>
>>  #include <linux/string.h>
>>  #include <soc/spacemit/k3-ddr.h>
>> @@ -41,7 +42,7 @@ void spl_perform_board_fixups(struct spl_image_info *s=
pl_image)
>>  		fdt_fixup_memory(spl_image->fdt_addr, gd->ram_base, gd->ram_size);
>>  }
>> =20
>> -static int read_ddr_part_number(char *part, size_t part_size)
>> +static int read_tlv_string(u8 type, char *buf, size_t size)
>>  {
>>  	struct tlvinfo_header *header;
>>  	u8 contents[TLV_INFO_MAX_LEN];
>> @@ -62,12 +63,12 @@ static int read_ddr_part_number(char *part, size_t p=
art_size)
>>  		if (entry->type =3D=3D TLV_CODE_CRC_32)
>>  			break;
>> =20
>> -		if (entry->type =3D=3D K3_TLV_CODE_DDR_PART_NUMBER) {
>> -			if (!entry->length || entry->length >=3D part_size)
>> +		if (entry->type =3D=3D type) {
>> +			if (!entry->length || entry->length >=3D size)
>>  				return -EINVAL;
>> =20
>> -			memcpy(part, entry->value, entry->length);
>> -			part[entry->length] =3D '\0';
>> +			memcpy(buf, entry->value, entry->length);
>> +			buf[entry->length] =3D '\0';
>> =20
>>  			return 0;
>>  		}
>> @@ -92,7 +93,8 @@ static int setup_ddr_plat(void)
>> =20
>>  	plat =3D dev_get_plat(dev);
>> =20
>> -	if (read_ddr_part_number(plat->part_number, sizeof(plat->part_number))=
)
>> +	if (read_tlv_string(K3_TLV_CODE_DDR_PART_NUMBER, plat->part_number,
>> +			    sizeof(plat->part_number)))
>>  		plat->part_number[0] =3D '\0';
>> =20
>>  	return 0;
>> @@ -117,10 +119,23 @@ int spl_board_init_f(void)
>>  	return 0;
>>  }
>> =20
>> +static void setup_usb_serialno(void)
>> +{
>> +	char serialno[33]; /* 32 chars max plus '\0' */
>> +
>> +	if (!CONFIG_IS_ENABLED(USB_GADGET))
>> +		return;
>> +
>> +	if (!read_tlv_string(TLV_CODE_SERIAL_NUMBER, serialno, sizeof(serialno=
)))
>> +		g_dnl_set_serialnumber(serialno);
>> +}
>> +
>>  void spl_board_init(void)
>>  {
>>  	/* Initialize Zicbom block size for SPL cache maintenance */
>>  	enable_caches();
>> +
>> +	setup_usb_serialno();
>>  }
>> =20
>>  u32 spl_boot_device(void)
>>=20
>> --=20
>> 2.56.1
>>=20

