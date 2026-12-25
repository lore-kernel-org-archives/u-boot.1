Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856CF606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 14:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GrSSsJBB;
	dkim=pass (2048-bit key, unprotected) header.d=sigxcpu.org header.i=@sigxcpu.org header.a=rsa-sha256 header.s=2024 header.b=Y6OzwxX6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 544B2409CF;
	Fri, 25 Dec 2026 14:30:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EoOCFUp1cNSn; Fri, 25 Dec 2026 14:30:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5F7F740AA6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209054;
	b=ZOiOikTebpHmVgOu4eoIBfEITYT/SQ4fsKCHdP8hbKtUZgsAZDvW9iz0apIbnYg1QCJg
	 Xt6X92xcS3BH5/ImvUdHNb/N3RSg4hoIloYRuh68YJzGnoMFo3UlTbXw4ABWgrI8yywGz
	 7dhUL2bIOhYzDVyl/KcXgpCrIITzdEITAJK/9UfwDns4tQ0GLDMtz8wF8vOb4MRuTNV5Y
	 bmyQ96M4GbEA5b11j3CJ/fUqb5SGGSnbZIoYiWmTmn3qM9kEX5fnMQAzXxdATcenDzVmF
	 D/lbcfVXtvaYRq+Gh05KHvQzyhUpnZD086YMmZ90Qu0JC1ziKscHB6mUvHWZw8IBdKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hqANi1WspwqWZT7vvf4T/mMUrkUoFlpe46ZEtMZyIWQ=;
	b=oQsMas7wFn18bDfMJcGiW+sqqnFJrS8zlmb/YpSFGSkPqkOoo+Gz8SncQuctkBlxR1lI
	 swtXdIjXFCZUWlTEwQWp+AThI7UpTtMqszdj0GQ+g/V/7WsxL584LVpWaQQc++0ZYuL/H
	 4nKtAWs55b/AA256dPSti/V7FSn6Vo8cB/AR8dNh9583E3Ln2ir0J6CP87ZOuOORPWom6
	 lHJIuVEvE4DpjVkGEEwvT8nIYdA/qHp0nKwC9m8Fbz7EMvLUs4Avyl+LzTZAqIJvvbCEt
	 SiTviKD1fimrwmEOsc4Lze3eGhEc8U2qjgmbv/ThsWa+ed0Nw105veeIniJ+kxoQSSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798209054;
	bh=hqANi1WspwqWZT7vvf4T/mMUrkUoFlpe46ZEtMZyIWQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GrSSsJBBkaa5FMFY+2SFDnTykMyiOqRtT0fb8lw2HRFcxL9EPdk/+oTbL6OA5C1Tx
	 05UQ+CrWtYqZUimXO+rA0oTv0wF3fEnh4E1c2cjyyy5mpf45CP1dMPcA6kGdRM5xLG
	 xRnGAtUj6co5jXkDwoLdxiqLg8M2oWH6C4sIzjKi8/VZj8PgJD4X+3fY6lMKsj+zME
	 7vUYCcmP/zp7QJOFmxqYYN3sGsY0QtrGr76fFmQReaDmudIK1gv3ILc7yGj0EzJBxZ
	 gocE749Si0tdhsQRBQBgDEXJlSK+hwenu2XrbphocYsLr+cBVyYIBM7mtD9MbIoKv1
	 UZ8IDwfthqtHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F7F740AA6;
	Fri, 25 Dec 2026 14:30:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D79F266
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:21:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4AC69400E0
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:21:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NJD2-Rb4k6U for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 13:21:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 393ED40079
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=agx@sigxcpu.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=sigxcpu.org
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=sigxcpu.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sigxcpu.org header.i=@sigxcpu.org header.a=rsa-sha256
 header.s=2024 header.b=Y6OzwxX6
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 393ED40079
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:21:07 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 922C782FC7; Fri, 25 Dec 2026 14:21:05 +0100 (CET)
Received: from honk.sigxcpu.org (honk.sigxcpu.org [24.134.29.49])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 4F9CD8056B
 for <u-boot@lists.denx.de>; Fri, 25 Dec 2026 14:20:58 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=sigxcpu.org
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=agx@sigxcpu.org
Received: from localhost (localhost [127.0.0.1])
 by honk.sigxcpu.org (Postfix) with ESMTP id C1606FB03;
 Fri, 25 Dec 2026 14:20:56 +0100 (CET)
Received: from honk.sigxcpu.org ([127.0.0.1])
 by localhost (honk.sigxcpu.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bzXfYD6d3mjr; Fri, 25 Dec 2026 14:20:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sigxcpu.org; s=2024;
 t=1798204855; bh=5aBKgYTVB2OeKi5eVWE0GBPI3NVWLFbqiDYrUWrxOUs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=Y6OzwxX6ORCteMDsaTIC+mik3XaMMeh+btGq7DbEaeeO7A8QVZxF2pYkkioAUy+m0
 rei2Nycj2JxsSliL3aeiMyYtjwhxN1M1zY72lEXUEfvF+SwGiCUh2UsQ899RDvGQsr
 /+L7paZqj3VPdE3O46trMWC8Vv0rpCGIPpRSIe3icSCBqO9UiV+aXhRtaOR/ocQ7tH
 1sWun2NL1vAVwapjQuZTJ4egSiGvFgKTp6jjDQ+NvU14oTRQOOmGSWkPlSWObY8gV+
 VWq4vD/ByJHZyzoDoDcvPJnCo1lyYlTOpKcIF6DFfy12eu1TMrjjyxXG03nbqlHgwY
 pYfUgaxbPLsqw==
Date: Fri, 25 Dec 2026 14:20:53 +0100
From: Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>
To: petr.hodina@protonmail.com
Cc: u-boot@lists.u-boot-project.org, u-boot@lists.denx.de,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 Michal Simek <michal.simek@amd.com>, David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH] efi_loader: find the vidconsole anywhere in stdout
Message-ID: <ay5ttfnEAOcnTi8y@quark2.heme.sigxcpu.org>
References: <20261225-efi-console-vidconsole-v1-1-415d93f29475@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261225-efi-console-vidconsole-v1-1-415d93f29475@protonmail.com>
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Fri, 25 Dec 2026 14:30:44 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I was looking into s.th. similar the other day but that wasn't as
clean. This one works for me:

On Fri, Dec 25, 2026 at 11:07:16AM +0100, Petr Hodina via B4 Relay wrote:
> From: Petr Hodina <petr.hodina@protonmail.com>
> 
> Match "vidconsole" anywhere in the list so the mode follows the screen
> as it already does with stdout=vidconsole alone.
> 
> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
> ---
> On phones stdout is usually serial,vidconsole but the serial port is
> rarely connected and the screen is the console that gets used.
> 
> The EFI console size query only recognised stdout starting with "vidconsole" so
> it fell back to serial and left the text mode at 80x25 on a large display.
> 
> For example BengalOS (https://bengalos.phosh.mobi/) boots systemd-boot through
> EFI and its boot entries are shown misaligned.
> 
> A similar change was posted before together with taking the smaller of
> the two sizes but did not get merged:
> https://patchwork.ozlabs.org/project/uboot/patch/20210804102217.2419510-2-art@khadas.com/
> ---
>  lib/efi_loader/efi_console.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/efi_loader/efi_console.c b/lib/efi_loader/efi_console.c
> index 8d076058280..b4bfe737e54 100644
> --- a/lib/efi_loader/efi_console.c
> +++ b/lib/efi_loader/efi_console.c
> @@ -344,7 +344,8 @@ static int __maybe_unused query_vidconsole(int *rows, int *cols)
>  	struct udevice *dev;
>  	struct vidconsole_priv *priv;
>  
> -	if (!stdout_name || strncmp(stdout_name, "vidconsole", 10))
> +	/* stdout may list several devices ("serial,vidconsole,usbacm") */
> +	if (!stdout_name || !strstr(stdout_name, "vidconsole"))
>  		return -ENODEV;
>  	stdout_dev = stdio_get_by_name("vidconsole");
>  	if (!stdout_dev)

Tested-By: Guido Günther <Agx@Sigxcpu.Org>  # shift,axolotl

Cheers,
 -- Guido

> 
> ---
> base-commit: ece349ade2973e220f524ce59e59711cc919263f
> change-id: 20261225-efi-console-vidconsole-d77796127752
> 
> Best regards,
> --  
> Petr Hodina <petr.hodina@protonmail.com>
> 
> 
