Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB5A606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EhGsmjJ9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDUdsn29
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6AC1781FF7;
	Thu, 10 Dec 2026 14:22:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZqCj2JtN7paB; Thu, 10 Dec 2026 14:22:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38FDB81FAB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912533;
	b=gIvuz+z+YPfdicTtBkIj/qhuqtg6CWyyQ5nkuCK/DKYRBF8g62JybBk7s2AzXJclND3c
	 iBh45OHl5SB0+XVOSicGYetHh0seCOFxZTIKYoDdWo9LeM1Jn+APkMWvu0YFr4YLud4T2
	 JNwe9DywaCyOF5jHPn9Zxm4elGwE8l4nqcVKFe1J9XHTz4XvpGMtYXry2lGNxFR7TyCQb
	 ZMEEAwUCSovU2ZdNIqB5em+qsQV1FdH6Q30euLllcR6MwPPTHXqTih65LHRJrlf+ZcZ5m
	 6uP+28374ZE/OeLvEaQ5eHja4YU7ehQmuEGOjlbm1l8FRMDnTCHm00hlCNEkrsiSz1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=s+uUQfmC2+0HO9M8v4Egvt9w4ctordbAxFAP3PHdq9M=;
	b=TRMixnK6vzkURbEJS74D+YFqsv5zyW/brg5OgmMq/rp/VHA4HBUnPNZ0442D338K5jIZ
	 Y4c/QDyMzxhRmLrsI/IKRPtmDqVsOv7mQoywVUS6ynNjfjxJvYKQVN2SakQ0yxYI6/4cK
	 CIeqHvOgPBXH52ALBCEEl5LWHGw+E+65Fg6KU1aO1W8oHZQPtXG5rcldtAZ/D/vJmD7Li
	 gH3aFYrlJ/nz9cyWayWMkvoTqnPLA1LBt6Y9IQwsa9VSIgIA8clbLzLiAsZsXNrJLKVSl
	 6Loaec4Aaor7TLEjw1VH66dG6Gc5ELOXTze4sTm5vspMsQLKLTN6Tc5LRCNva2p54sg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912533;
	bh=s+uUQfmC2+0HO9M8v4Egvt9w4ctordbAxFAP3PHdq9M=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EhGsmjJ9Bh1MHH6xlZn5e/GF4e67DS3Z1bIAPiLpfpQMr44BSGBQQdJ+8Je9HkMCr
	 qGZZK4V+KK39c0R/GJiaUiEnZxS/OaeTMQpswoVTBqltm3n5tSoT1wXbpZYTFDJbwi
	 lQdPZXhzzhTgSq2ZzbeYSHRLPELgBkdggaPglDJHZ8OiH3CPKe/GyzcZOT/KgarSez
	 mg9rFeQbsi/9uTF7u50aR3OYdcMlKEgOxofzQx3XEka3YyWSS3xUeYvyKhcrZOVTna
	 wwqL54ncMzD3E9JMF/TmW3TJhAx5tZmOxaoQNlxL1cU6ODIpiTYRBadPbjhGKJ17Q7
	 xZPDfgvB55FPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38FDB81FAB;
	Thu, 10 Dec 2026 14:22:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EB62A478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:22:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DCE7E40BD4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VgY0XdNzATNL for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 46DB140B45
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bDUdsn29
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 46DB140B45
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:22:09 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 52210847DF; Thu, 10 Dec 2026 15:22:07 +0100 (CET)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id D09F183108
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 15:21:59 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=mkorpershoek@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 297F145B57;
 Thu, 10 Dec 2026 14:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D68E1F00ACC;
 Thu, 10 Dec 2026 14:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796912518;
 bh=s+uUQfmC2+0HO9M8v4Egvt9w4ctordbAxFAP3PHdq9M=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=bDUdsn29Mn0TjmopLYREzn1u2mHFCdYlhG23tww7NAvBuNPqvzZT/+hO6WWaK4F7B
 Z4TeLYk1rSJ2Y1pJzaybchkAGpU6/mCFLF6MsTEkG8L3DxMIYbVlvua1+ZX/PnBQUg
 n3C/vp7tHrDeSNMPIJxNuVogQcOcTeYPPzVJrJ7Z330Dz+n5lSIql0nNLdPgZMoDEZ
 xAvWO12A9uQt/zSjHSsQCwSCph6ief9uQOPo0ytpHn14Hld0/foUb1S9vha866Xtfa
 ni8qzzHxAoKLj757yCAm88Ept8k103LVKOpvTUEyV8SafJ/6ac+lx4qhi50qEwd7NK
 Mt1ZpPjIyrOKQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Guillaume La Roque <glaroque@baylibre.com>, Svyatoslav Ryhel
 <clamor95@gmail.com>
Cc: Thierry Reding <treding@nvidia.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jonas =?utf-8?Q?Schw?=
 =?utf-8?Q?=C3=B6bel?=
 <jonasschwoebel@yahoo.de>, Ion Agorria <ion@agorria.com>, Peter Geis
 <pgwipeout@gmail.com>, Guillaume La Roque <glaroque@baylibre.com>,
 u-boot@lists.denx.de
Subject: Re: [PATCH v2 1/9] fastboot: Add
 board_fastboot_flash/erase/get_part_info hooks
In-Reply-To: <179676399294.839739.6764328372501882126.b4-review@b4>
References: <20261205100545.106967-1-clamor95@gmail.com>
 <20261205100545.106967-2-clamor95@gmail.com>
 <179676399294.839739.6764328372501882126.b4-review@b4>
Date: Thu, 10 Dec 2026 15:21:55 +0100
Message-ID: <xhkdbld5xnrlo.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Svyatoslav,

Thank your the patch.

On Tue, Dec 08, 2026 at 22:06, Guillaume La Roque <glaroque@baylibre.com> wrote:

> Hi,
>
>
>> This allows boards to intercept fastboot flash/erase and modify/change
>> behavior according to board specifics like AES encryption or RSA signing.
>> Add board_fastboot_get_part_info to provide info as fastboot tool queries
>> during flash/erase.
>> 
>> Signed-off-by: Ion Agorria <ion@agorria.com>
>> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
>> ---
>>  doc/android/fastboot.rst      | 28 ++++++++++++++
>>  drivers/fastboot/fb_command.c | 70 +++++++++++++++++++++++++++++++++++
>>  drivers/fastboot/fb_getvar.c  | 30 +++++++++++++++
>>  3 files changed, 128 insertions(+)
>>
>> diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
>> index 8e15f287f9b4..e97a20365a7c 100644
>> --- a/doc/android/fastboot.rst
>> +++ b/doc/android/fastboot.rst
>> @@ -331,6 +331,34 @@ In this case, ``cmd_parameter`` argument of the function ``fastboot_oem_board()`
>>  will contain string "write_bootloader" and ``data`` argument is a pointer to
>>  fastboot input buffer, which contains the contents of bootloader.img file.
>>  
>> +Adding Custom Flashing/Erasing Hooks
>> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>> +
>> +U-Boot allows adding a custom hook that intercepts fastboot flash and erase
>> +commands for partitions requiring special handling. The hook requires
>> +FASTBOOT_FLASH to be enabled and is implemented via the ``board_fastboot_flash()``,
>> +``board_fastboot_erase()``, and ``board_fastboot_get_part_info()`` helpers.
>> +
>> +``board_fastboot_flash()`` and ``board_fastboot_erase()`` intercept flash and erase
>> +operations. The ``char *cmd_parameter`` argument contains the partition name and
>> +should be used to determine which partition to operate on, even if it is not a
>> +physical partition. For example, Tegra devices require the bootloader to be
>> +encrypted with the internal AES engine (for production devices pre-Tegra 4) and
>> +the BCT to be decrypted, updated, and re-encrypted. This hook lets you perform
>> +this operation seamlessly for the end user via just::
>> +
>> +    $ fastboot flash bootloader u-boot-dtb-tegra.bin
>> +
>> +``board_fastboot_get_part_info()`` reports the size of special partitions. For
>> +example, Tegra devices use boot0/boot1 to store the bootloader and BCT. This
>> +allows exposing the entire mmcblk0 to the user without risking the boot chain,
>> +while none of those special partitions can be exposed through standard means.
>> +This helper resolves that limitation.
>> +
>> +Helpers that handle the request must return 0, after which no further handlers
>> +for this parameter are called. Returning -ENOTSUPP continues normal execution,
>> +while returning a negative error code (-error) aborts.

This looks good and is very helpful for other implementers. Thank you.

>> +
>>  References
>>  ----------
>>  
>> diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
>> index 63b0f5705fe3..8a336913839f 100644
>> --- a/drivers/fastboot/fb_command.c
>> +++ b/drivers/fastboot/fb_command.c
>> @@ -27,6 +27,49 @@
>>  
>>  #define FASTBOOT_DOT_LINE_WIDTH_DEFAULT	74
>>  
>> +/**
>> + * board_fastboot_flash() - board-specific hook for flashing
>> + *
>> + * @cmd_parameter: Pointer to command parameter
>> + * @download_buffer: Pointer to fastboot download parameter
>> + * @download_bytes: Size of downloaded file in bytes
>> + * @response: Pointer to fastboot response buffer
>> + *
>> + * Implement a board-specific hook for partitions that require specific
>> + * treatment, such as encryption, dependency updates, etc.
>> + *
>> + * This call is triggered first, before any other fastboot flash helpers.
>> + *
>> + * Return: 0 on success, or a negative errno on failure, which will trigger an
>> + * abort of any fastboot flash events. Returning -ENOTSUPP will not trigger a
>> + * stop of fastboot flash events.
>> + */
>> +__weak int board_fastboot_flash(char *cmd_parameter, void *download_buffer,
>> +				u32 download_bytes, char *response)
>> +{
>> +	return -ENOTSUPP;
>> +}
>> +
>> +/**
>> + * board_fastboot_erase() - board-specific hook for erasing
>> + *
>> + * @cmd_parameter: Pointer to command parameter
>> + * @response: Pointer to fastboot response buffer
>> + *
>> + * Implement a board-specific hook for partitions that require specific
>> + * treatment, such as dependency updates, flags setting, etc.
>> + *
>> + * This call is triggered first, before any other fastboot erase helpers.
>> + *
>> + * Return: 0 on success, or a negative errno on failure, which will trigger an
>> + * abort of any fastboot erase events. Returning -ENOTSUPP will not trigger a
>> + * stop of fastboot erase events.
>> + */
>> +__weak int board_fastboot_erase(const char *cmd_parameter, char *response)
>> +{
>> +	return -ENOTSUPP;
>> +}
>> +
>>  /**
>>   * image_size - final fastboot image size
>>   */
>> @@ -458,9 +501,23 @@ void fastboot_data_complete(char *response)
>>   */
>>  static void __maybe_unused flash(char *cmd_parameter, char *response)
>>  {
>> +	int ret;
>> +
>>  	if (flashing_refuse_if_locked(response))
>>  		return;
>>  
>> +	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {
>
> not needed flash was enable only if FASTBOOT_FLASH is set.

Agreed with Guillaume, do we have to add __maybe_unused to
board_fastboot_*() ?

>
>> +		ret = board_fastboot_flash(cmd_parameter, fastboot_buf_addr,
>> +					   image_size, response);
>> +		if (!ret)
>> +			return;
>> +
>> +		if (ret && ret != -ENOTSUPP) {
>> +			pr_debug("board_fastboot_flash failed with %d", ret);
>> +			return;
>> +		}
>> +	}
>> +
>>  	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
>>  		fastboot_block_flash_write(cmd_parameter, fastboot_buf_addr,
>>  					   image_size, response);
>> @@ -489,6 +546,19 @@ static void __maybe_unused flash(char *cmd_parameter, char *response)
>>   */
>>  static void __maybe_unused erase_partition(const char *name, char *response)
>>  {
>> +	int ret;
>> +
>> +	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {
>
> Same here
>
>> +		ret = board_fastboot_erase(name, response);
>> +		if (!ret)
>> +			return;
>> +
>> +		if (ret && ret != -ENOTSUPP) {
>> +			pr_debug("board_fastboot_flash failed with %d", ret);
> nit flash instead of erase 
>> +			return;
>> +		}
>> +	}
>> +
>
> erase_partition() is also called by flashing_wipe_userdata(), for
> "userdata" and "metadata" on every lock state change. A board hook
> that returns 0 for those without erasing them would skip that wipe.
> Could you mention it in the kernel-doc, so boards know this hook is
> on that path too?

Yes, maybe we can add something in the lines of:

"""
board_fastboot_erase() will also be called via flashing_wipe_userdata().
To make sure that userdata/metadata are erased, you should
return -ENOTSUPP in your board specific handler.
"""

To the doc of board_fastboot_erase(), after
"This call is triggered first, before any other fastboot erase helpers."

With both Guillaume's remarks fixed, please add

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

And feel free to take the fastboot patch through tegra.

Do please let me know when this gets picked up though (for example by
including me in your pull request to Tom) as there are quite some
in-flight series on fastboot.
I anticipate conflicts.

Thanks
Mattijs

>
> Guillaume
>
>>  	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
>>  		fastboot_block_erase(name, response);
>>  
>> diff --git a/drivers/fastboot/fb_getvar.c b/drivers/fastboot/fb_getvar.c
>> index a85e1b0915a8..fee269b5d856 100644
>> --- a/drivers/fastboot/fb_getvar.c
>> +++ b/drivers/fastboot/fb_getvar.c
>> @@ -32,6 +32,30 @@ static void getvar_is_userspace(char *var_parameter, char *response);
>>  static void getvar_unlocked(char *var_parameter, char *response);
>>  #endif
>>  
>> +/**
>> + * board_fastboot_get_part_info() - board-specific hook to get partition size
>> + *
>> + * @part_name: Info for which partition name to look for
>> + * @response: Pointer to fastboot response buffer
>> + * @size: If not NULL, will contain partition size
>> + *
>> + * Implement a board-specific size check hook for partitions that require
>> + * specific treatment, such as composed or hidden partitions etc.
>> + *
>> + * This call is triggered first, before any other fastboot get_part_info
>> + * helpers.
>> + *
>> + * Return: the partition number on match (starting on 0), -1 on no match, or
>> + * a negative errno on failure, which will trigger an abort of any fastboot
>> + * get_part_info events. Returning -ENOTSUPP will not trigger a stop of
>> + * fastboot get_part_info events.
>> + */
>> +__weak int board_fastboot_get_part_info(const char *part_name, char *response,
>> +					size_t *size)
>> +{
>> +	return -ENOTSUPP;
>> +}
>> +
>>  static const struct {
>>  	const char *variable;
>>  	bool list;
>> @@ -125,6 +149,12 @@ static int getvar_get_part_info(const char *part_name, char *response,
>>  	struct disk_partition disk_part;
>>  	struct part_info *part_info;
>>  
>> +	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {
>
> same here
>
>
>> +		r = board_fastboot_get_part_info(part_name, response, size);
>> +		if (r != -ENOTSUPP)
>> +			return r;
>> +	}
>> +
>>  	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK)) {
>>  		r = fastboot_block_get_part_info(part_name, &dev_desc, &disk_part,
>>  						 response);
> Guillaume
>
> Regards,
> Guillaume
>
> -- 
> Guillaume La Roque <glaroque@baylibre.com>
