Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F30A606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 18:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iyB+usZM;
	dkim=pass (2048-bit key, unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=m192+KEF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E330F81F3D;
	Tue, 15 Dec 2026 18:44:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7rBxFV-VYtA; Tue, 15 Dec 2026 18:44:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B2CF281F65
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797360241;
	b=a9787t2MmO+LPaRDhP5u0KvGcximphfXMiuelF+cyEHphrG+V0t1MAEJcxgj14A169st
	 kgAbF0OG0AxER4H74rGsDxttZUy1UxIOMv8tlWlzipXsoSZDB3ECxv6+kD0JEl4gWcig5
	 bd3sQrPx4UBLxo2LPT2JoEtnTfevPrEHROezra5haX6rZKtc/pBydziGv5JcVaS/zzdfK
	 fpqKe0UplaudVQ/6plw8GrqA47frBS9TqWVrWFg1WUIJbt/STEFymkZs771SxuyV0ge7V
	 kdYtilmmrt18OZD/l+bvOF2LJfkw4ktyheeGMlQOl3YKN8fQ1jBYp3hzadQmUFGC5oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797360241;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/FS8hpQC8H86Rom9XPFYHcDamn5fWkuu70Y9JZ45A8E=;
	b=Dfn/38kEIkRlywuKZyjXV1L3XZvU6KFe/VEyHhNakrTb/6QX/He2RiYQN+DT9CLPLTeI
	 PHJC1r6FtqasIbBiFGTg2S308OoWn8U0JkXufK8crVCZb2lkRPnohSnCpMJsHZXGWACjT
	 MRsvF1WAEK379j70dU3TGyZiap0V/90eSvTZJLsX3ocCTlKc675DgGYkSE6d3pUZXCycQ
	 pYghgLqPFsd7ajyfB+MsU/+yN6priVCstbHVau2b7CyYK8tdf10b0nodC3+1WLF28XhMG
	 RVB9q7jwla7yMFh66naWvqzsxxpf6Z7T/DDvzaY9h5XJkelqUeIPtECpFA6MIVrpw3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797360241;
	bh=/FS8hpQC8H86Rom9XPFYHcDamn5fWkuu70Y9JZ45A8E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iyB+usZMAiH4n2UGsOZWjwwzjAq4cWNpOINlE52WbX1CEWo+E5zfpcKVc5UTRc3eq
	 xZx9qmNCLkoIScH9mqDdCf4EYXnhdqZ5AijgvnAf6QfJ0FzLpmrbN/LnE7LesZSKwA
	 DceLKTiQwRPMV9gWDYQD/l1UkA5LdecHNBYIZkxKiNTBxPyGU1yZ7ZRpIpM+O852Jg
	 /OfSJ+YqYVQY+RtDOFWtiwJF8kZe8gQA8eQObK2Z0YTWq6jzVSS1wGDSURwF15tx69
	 bsADMPGzF0aQrmM01YLSi5PWGXKB6r+ujS8GlX9Idwc04ndlNivb2UxwA17bdI81pz
	 Hdp/33wEXT2dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B2CF281F65;
	Tue, 15 Dec 2026 18:44:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 982B6F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:44:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7DC3F400D8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:44:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AuLZ1AS65hU4 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 18:43:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 91B5F400D0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.172;
 helo=smtp-8fac.mail.infomaniak.ch; envelope-from=u-boot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=m192+KEF
Received: from smtp-8fac.mail.infomaniak.ch (smtp-8fac.mail.infomaniak.ch
 [83.166.143.172])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 91B5F400D0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:43:56 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:7:10::a6c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jpmCt0HgwzqXl;
 Tue, 15 Dec 2026 19:43:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797360233;
 bh=/FS8hpQC8H86Rom9XPFYHcDamn5fWkuu70Y9JZ45A8E=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=m192+KEFX/2atYq8DAxUD/cIvq3O/IQGeXyiXdHUZ8GRxM11jnQ+coNbMlYY+Ejkd
 cWZwtqCeirsJL5UCaKHOu5nLQzivA3owxCy1eIxvhBzXhsbiS8ixMdoqYHjGlp6vYD
 RoGNLiILuT77/Kr6Waj/XlRKoK9p/uhWCctBcTRmUNp75QUjeyYdjBFwV3aq3t3B93
 9wTVoaxsNZazxO/ETaFYhoeMZS0tXoEHf4vbze0q8Zjr0kGCIGO3WBmoVdE4s0GhDM
 4ww+oRBiM35EYFn/16ejI/aPCDLzOwCtASFkd6v78t69Q2peI/ToRTM4sjgxvNzhgO
 PqTVaaJlmdVWQ==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jpmCq51Nyzs8m; Tue, 15 Dec 2026 19:43:51 +0100 (CET)
Message-ID: <ea33ba15-178f-4c7c-b38a-3b25fc9ecee8@0leil.net>
Date: Tue, 15 Dec 2026 19:43:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rockchip: rk3399-rock-pi-4: Enable IO-domain driver in SPL
To: Igor Velkov <iav@iav.lv>, Peter Robinson <pbrobinson@gmail.com>
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Jonas Karlman <jonas@kwiboo.se>,
 u-boot@lists.u-boot-project.org
References: <20261103-b4-rock-pi-4-spl-iodomain-v1-1-8dfc34a5e2e2@iav.lv>
 <CALeDE9N5MB5NhLeyRiJX8TsaabLXpNCyFKu0sjoYufPaGiM5tQ@mail.gmail.com>
 <20261103-re-pbrobinson-spl-iodomain-1@iav.lv>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <20261103-re-pbrobinson-spl-iodomain-1@iav.lv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On 11/3/26 7:08 PM, Igor Velkov wrote:
> Hi Peter,
> 
> On Tue, 3 Nov 2026 at 09:14, Peter Robinson <pbrobinson@gmail.com> wrote:
>> Shouldn't the dropping of regulator-always-on and regulator-boot-on go
>> upstream into the DT proper? That change seems auxiliary to the fix
>> for the voltage reset.
> 
> They are part of the fix: rockchip_iodomain_probe() calls
> regulator_autoset() on vcc_sdio, and with either flag and min = max =
> 3.0 V in the current DT that sets vcc_sdio to 3.0 V. The I/O domain
> then goes to 3.3 V with the card still at 1.8 V.
> 
> Linux does not need them dropped. The Linux DT patch [1] lowers the

The point is not whether Linux needs them. The Device Tree is a 
description of the hardware. If it can be turned off safely, then it 
should be described as such. Ideally, the Device Tree should be 
identical between U-Boot and the Linux kernel as the hardware doesn't 
change depending on the software implementation.

With the addition of vqmmc-supply property in your kernel patch and 
considering that nothing else but SDMMC functions are used in the IO 
domain (see GPIO4_B0 to GPIO4_B5), it should be safe to turn it off when 
no SD card is available (U-Boot does it after all, so why shouldn't the 
kernel be able to do it?). I have only checked Rock 4B schematics, so 
it'd be better to check all impacted boards whether they use vcc_sdio 
elsewhere.

Reading the description of regulator-boot-on, this should only be used 
for regulators whose state cannot be read by software. That is 
definitely not the case for vcc_sdio (and likely all other rk8xx 
regulators), so we can remove it from the Linux kernel as well, it 
should turn it on if it isn't already turned on by U-Boot.

So, from the above, it seems nothing prevents Linux from having those 
two properties in its Device Tree, and actually even better than not 
having them as it allows Linux to reset the SD card and not have to 
depend on U-Boot not breaking things/putting things in undesired states 
before Linux gets handed the card.

> minimum to 1.8 V; with that DT, autoset only enables the regulator and
> the override is not needed. But [1] has to be merged in Linux, synced
> into dts/upstream and released in U-Boot first, which is months away.

Come to it, if we reaaaaaaaaally need to adapt for Device Tree changes 
before they are available in devicetree-rebasing, I **much** prefer to 
actually have those changes rather than hack things like here. It's 
pretty simple to see if something is still required or not after a DT 
sync by just checking whether the properties/nodes already exist in 
dts/upstream, but with the changes as in this patch here, I have to dig 
into the commit log again, remember if it's safe to do, and then do a 
revert and properly justify why I can do it without breaking stuff.

> Until then a kernel with [1] runs the card in UHS, and SPL without the
> override fails to boot after a watchdog reset or a panic. So I'd keep
> v1 as is and send a patch removing the override once the DT lands.
> 

question: are the slower speed modes actually supposed to be able to run 
at 1.8V?

My understanding is that we won't reconfigure the card (we cannot, since 
the supply to the card is not controllable), but U-Boot also doesn't 
enable MMC_UHS_SUPPORT (and its SPL variant), so it means we'll try to 
switch the card to the slower modes without switching the voltage of the 
supply. According to Physical Layer Simplified Specification Version 
3.01, "Once the card enters 1.8V signaling mode, the card cannot be 
switched to SPI mode or 3.3V signaling without power cycle. If the card 
receives CMD0, card returns to Idle state but still work with SDR12 
timing.". This means to me we need to support SDR12 in U-Boot, which is 
only enabled if MMC_UHS_SUPPORT (and its SPL variant) is enabled as far 
as I could tell. Then the next question comes.
Another option is to do a PMIC reset if we detect a warm boot, to force 
the SD card to be restarted in 3V mode. On RockPro64, Puma and ROC-PC, 
there's a GPIO to do that, but unfortunately at the very least the Rock 
4B doesn't have the same trick up its sleeve, so we'd need to send an 
I2C command to the PMIC early enough in the boot process. The next 
question still applies (because it's a given someone will want to enable 
faster speed modes if the Device Tree claims it supports it, and U-Boot 
defconfig doesn't have it enabled).

question: what happens if U-Boot switches the card to 1.8v but not Linux?

What happens if you apply this patch here, enable MMC_UHS_SUPPORT and do 
some SD card transfer in U-Boot, make sure that the SD card is in 1.8V 
mode with e.g. SDR25+ before booting an older Linux kernel version (one 
without 
https://lore.kernel.org/all/20261103-rockpi4-sd-uhs-v1-1-fa394d2046e1@iav.lv/ 
applied)? I'm assuming this won't work (or be out of spec) because Linux 
won't turn off the vcc_sdio and thus not reset the SD card, and we're 
then out of spec, because Linux will switch the card to 3.0V without 
doing a power-cycle.

It's possible someone installs a newer U-Boot with an older (e.g. 
stable) Linux kernel and now it won't work (or be out of spec, at least 
that's my understanding). Not sure what is possible here, we cannot 
control the power supply to the SD card, and doing a PMIC reset before 
booting into Linux like I suggested in the previous question is out of 
the question as that's just an infinite boot-loop :)

Cheers,
Quentin
