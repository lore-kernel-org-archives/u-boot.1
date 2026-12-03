Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D661B606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 22:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jjVKAx7k;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=POhrcrfn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A540360E10;
	Thu,  3 Dec 2026 22:37:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7pIhNMsVBZ9U; Thu,  3 Dec 2026 22:37:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E464E61B32
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796337438;
	b=MZWni/Das40lg/Py3LImlKQPclQadVzQ+cOJOD11RceTPiGo3dSFtGmaoQp5LR9NZrzP
	 asrkateFtixeAQnWSn1jsAzJkuQTQcxoKE4Qmil/m2m1b3Kxlx6XMeUO+nnw0Nwsz2ZkX
	 qX1Pe1X7AAZ/ACl10F6UJbfk7aw3sFiJlM71gHnBgq63HJhabKsgt7XT9LqXVutYc2ciO
	 BX9y90duhnG78PySHVMw8MQE6eVlpOZq0w//6UaIi8Yy4cODEt3kivQsT9qStbN2g9Pgw
	 8V6UeBzRubuXJCNKnT5V/Cj3whCtuFySRyqF1dB2jK34fdc2Jf3HOpnWqAZoT4WSWow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796337438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ztL5PNlIIseHXE1bhY++cS+TKQYi9t6AJCYhuXIZQ6M=;
	b=pPP9g6QFOfv1joyQ6I4dGBQcSel/LqS/h+DJlPoja2N/JAPRdySAsojVdBrC3w/tR9G5
	 KDpmhLg9jksVu9Aerpk4Mz/DI7KnTx2PQgtR3KiMH8bqyOV5U8WLJc3BPNcnW0cc1p8SH
	 Tg3IaAigFply8yob+V6VFgWVlQ682ZbkBw1LaOmgYj7cfvK7HCsl+b3SH2M21DKo1bDfq
	 38yCRsntbXkBn8kFf6DGMc2DtsdI38sE0dPFKclvNgfPkYu7V0hcDTuGeffg6mwEhAfAY
	 7bwdglogHKMShUMnDIDjWvTCCwiaJdCA3motPuRAaqopGJODBGhvDZMdvDOHqJZmZNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796337438;
	bh=ztL5PNlIIseHXE1bhY++cS+TKQYi9t6AJCYhuXIZQ6M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jjVKAx7kFI/Cy4WWmMI1uqOa/kXhBn9/72e0Y1vVrrRzb3pgHApDGh1WQWgW3zRQy
	 /ul04At16/EWpV/0bITJyTlNpuVS+RHC8q9YU7lNoEOjhnummZb/gBin37bx8hiogh
	 JlUpyRbSmItokO3aCPm6w9oyIO6ctNsELEaP+e2g6jUF7Xx3tUO0dYlyKzTDjajVqs
	 R+cCN0XQhbIaF8LqaXsP2Zpf08jGK213Y9frbQ7feiHUJ7wCQ/NZ6ShZf+Cwgirhng
	 pInDdNH6LPEv3xuyTVwEBPyFr28rh9xVW1nFJs8H2E5OtaTRHTQ1VpyO+NpH5ffsjL
	 1BAnnknCulqPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E464E61B32;
	Thu,  3 Dec 2026 22:37:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D41632FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:37:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BA32940118
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:37:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P_ZuX6oLrW1j for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 22:37:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F2C9640103
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1133"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1133; helo=mail-yw1-x1133.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=POhrcrfn
Received: from mail-yw1-x1133.google.com (mail-yw1-x1133.google.com
 [IPv6:2607:f8b0:4864:20::1133])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F2C9640103
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:37:14 +0000 (UTC)
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b60552bebaso2987747b3.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 14:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796337433; x=1796942233;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ztL5PNlIIseHXE1bhY++cS+TKQYi9t6AJCYhuXIZQ6M=;
 b=POhrcrfnzaKFgoOhunUoiz9XahgLuJz9izFxI3Mq81QLIEIvPYFstxekh+C5DKsodf
 JLq+EvRZp5Oi3Xl7HqFz85hxiKm+9wL0qDPab1t1bCoqwhDPjkTPHExLZaoQS6+j+rW6
 wPcOt4lwhfYZsaEmxz6QiLKOV16N1ppYvXVkoRBNXJKwoMPSW6zzHSLd6II26be7/RzM
 0pi/zqw8kNczcOtQUOmdUExFdhH8PYog1pyX2kiUFU1yFRUB7z3PnGzfcOGlnC9yIFqG
 ThaIjbgtS2CLtDHu//bQ7VJm11buNpsAoEZ/aASDRBhxODCtsAE5jk+20fbXP8/5Unyy
 N+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796337433; x=1796942233;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ztL5PNlIIseHXE1bhY++cS+TKQYi9t6AJCYhuXIZQ6M=;
 b=gDz7gq96TDNhQw/HXr/G0Hq+x3eTOAq1dP1tGkZK1lT8QFZFmQJf5wTBqhSACGHlDR
 a4cEBPjR47D4aOJE9Afw3v2GPjxOG5Ho76bOd9wVQrLRg3ST6gpLTYiQW8qJ/ZtSLeIF
 XEdzcOM1jyPp2a38GYgpSZBUg1i2Z3/QXTjDmiup2rgIEhOPm4LbN12mA2+26N1ekwLc
 gG5e1c+4uXPcN1B5KKHgCN3iKgnMpLjkMJ/04Gu25btXsyoj7XdZNFcKHUtVOwy2s8Yo
 ePLE64PfMUF3uhjmAE1pAThzok91Yhawq3b9G7c6SFV9sBcACEGMTsSOuaMvyql/dsTJ
 4Glg==
X-Forwarded-Encrypted: i=1;
 AL+hErE1qo8FiI/4JZ9kBgyinZac8H0EZWFRELayrTYjyrPW0K5ik83MCODobeiiml+EHmlAiApPvPI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9prQT5l8Ks7LQUjkbyX8oe2DUuutfGOWBW+PbuH+asaur0rScE
 fZDHRWCkXPbVHM6rUuz/f7nxkpHGdSQBAgmyWFaaeTUGkuZel1e1KfNET4+s0eGEB6E3ipSUeku
 FBKWQpjrd32jABBKXYVy4i1UmppEPiqqbSB/qxlSdOw6Ar31VV/zjHx0=
X-Gm-Gg: AZFdTZextjl3ZrLs2hGnOngNCT00/FgBWU2kYZFqnUwoCzwX0bf1Ux/tyMre7pZuNIW
 WWZP21bqUUGrjd40YCwMBpEjQFcFPaHXJU5U75SGTT3y4CjkfButJ4SEO+wYSL1I3RFUBaSWv1o
 QuKtxDK8/A74b0zpdBds3NofaWacz3ZEev9PWpKArWlVcK+yXcUnXec+JCg13+Y0AwuHCLaXNk2
 Q1ql5ti/s3RAE3Ej/Ju8RA9hc8ob5GEsd5qd4+Bu8ZJ9wKAOyw6BmdJaRUa+H1rrMvMFWuoPZ6X
 QEcWRma4TchfbKz3/SJww8EL3bzS7FKNmifCDyi7BI06K3di5IaARt4CfMJqbDN+XPq0ig1Fn3U
 0OTvMMck0zJ4X4gUPgTD0VBDf3nA16ICFyKEFJ4hUcC+uoHhJtFvtkHtROk+lUchWWswcTftE73
 mLsUhYDRLJkF/6AqP+mNc3x6NZMV3RkVJYOBThZIc9BAPFD5rBTtzlApEthW+A4008Tw8MOivVp
 I0LRrlvyDr+eUso3VJrBllHQ3GruFATsU6arGyEQMPNF/lXUU/wR3Ejqplkwx30XYIex/4ik+Fe
 H45Se3pM3B+yb9zXI56tBigcBOqntVueozof7t1fLNJ1w2fcZINj4ZrgLFS2yFlTFcpxtNM5U6M
 k+lKrj0wqONxxczaBEP4AXTQM2WJ5wKkhr9+EpGzFnvAERWCp4vM9Etmde0SnhMQwO8Of5toC0Y
 uQWsB+fm7+VzaNMArTA7WM7z07bZPVDJ23sMN5ZmQ6HmcRuGHEh8P9W2OdvnaG8smtEwvK
X-Received: by 2002:a05:690c:260f:b0:8b4:c71b:e4d6 with SMTP id
 00721157ae682-8b660d64e7bmr1930147b3.35.1796337433173; Thu, 03 Dec 2026
 14:37:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <a898b98a-10e4-435b-a9ba-7e4955f3529c@nokia.com>
 <CALeDE9M24jHTH6RugU32D_oo4nRvD+Q82dhQ59eKE+AA0g8zNw@mail.gmail.com>
 <a17c60dc-ed12-4eaf-ac31-c02412be936c@canonical.com>
In-Reply-To: <a17c60dc-ed12-4eaf-ac31-c02412be936c@canonical.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 4 Dec 2026 00:36:36 +0200
X-Gm-Features: Aa3M54oxsM6BNsJn4JZC4w22WX5iRWplKdgSLedaztW3XYmOanntBatdLVP4c-Q
Message-ID: <CAC_iWjKk+oE1+dgBvnUrfh_QGgo7A6SMTwujSb8-1bnknmKyUA@mail.gmail.com>
Subject: Re: EFI support for ubifs?
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Peter Robinson <pbrobinson@gmail.com>
Cc: Michael Lawnick <michael.lawnick@nokia.com>,
 Kyungmin Park <kmpark@infradead.org>, 
 Heiko Schocher <hs@nabladev.com>, u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 23:49, Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> On 12/3/26 15:02, Peter Robinson wrote:
> >
> >
> > On Thu, 3 Dec 2026 at 13:20, Michael Lawnick <michael.lawnick@nokia.com
> > <mailto:michael.lawnick@nokia.com>> wrote:
> >
> >     Hi,
> >
> >     is there existing or someone working on EFI support for ubifs?
> >
> >     We are using EFI_SIMPLE_FILE_SYSTEM_PROTOCOL which is currently mapped
> >     to ext4 on U-Boot startup. In future we might need to boot from ubifs.
> >
> >
> > Actually I believe it's actually VFAT, that's the only filesystem that
> > is mandated by UEFI.

The read on this is quite confusing and has caused endless discussions.
The spec says the *firmware* must always support FAT. IOW if your ESP
is FAT the OS is guaranteed to have support from the firmware.
There's nothing that prevents you from using whatever filesystem you
want as long as your EFI implementation supports it.

Cheers
/Ilias
>
> U-Boot's UEFI implementation works fine with ext4 and fat.
>
> I don't think anything is missing in the UEFI part of U-Boot for using
> the UBI file-system. Zhe UBI file-system needs to be corrected.
>
> # Why doesn't it work
>
> The EFI sub-system does not install a simple file system protocol on the
> UBI partition device because fs_set_blk_dev_with_part() fails.
> ubifs_set_blk_dev() does not accept a non-NULL rbdd parameter. It
> further fails during cmd_ubifs_mount() becuase ubifs_mounted is set too
> late.
>
> blk_get_device_part_str() fails to fill parameter desc for UBI devices.
> So even with the load and bootefi commands you cannot boot any EFI binary.
>
> In the eficonfig command, the directory is read. This fails due to an
> illegal free() in the ubifs driver.
>
> # What needs to change
>
> ubifs_set_blk_dev() needs to be changed to accept a non-NULL block
> descriptor (rbdd).
>
> cmd_ubifs_mount() needs to be changed to set ubifs_mounted before
> uboot_ubifs_mount() and reset it on failure.
>
> blk_get_device_part_str() must fill desc.
>
> The illegal free() must be resolved.
>
> Best regards
>
> Heinrich
>
> ===
>
> For testing I built qemu-riscv64_smode_defconfig with
>
> CONFIG_CMD_LSBLK=y
> CONFIG_CMD_MTD=y
> CONFIG_CMD_MTDPARTS=y
> CONFIG_CMD_UBI=y
> CONFIG_SYS_FLASH_CFI_WIDTH_32BIT=y
> CONFIG_FLASH_CFI_MTD=y
> CONFIG_UBI_BLOCK=y
>
> and executed the following:
>
> # Create ubifs volume
> mkfs.ubifs -r ./ubifs/ -m 1 -e 262016 -c 112 -o ubifs.img
>
> # Create config file
> cat > ubinize.cfg << EOF
> [ubifs]
> mode=ubi
> image=ubifs.img
> vol_id=0
> vol_size=28MiB
> vol_type=dynamic
> vol_name=rootfs
> EOF
>
> # Generate UBI image
> ubinize -o data.ubi -m 1 -p 256KiB -s 1 -O 64 ubinize.cfg
>
> # Adjust to required flash size
> truncate -s 32M data.ubi
>
> # Launch U-Boot
> qemu-system-riscv64 \
>    -machine virt,acpi=off,aia=aplic-imsic \
>    -cpu rva23s64 \
>    -m 4G -smp cpus=2 \
>    -nographic \
>    -kernel u-boot \
>    -netdev user,id=net0 \
>    -device virtio-net-device,netdev=net0 \
>    -device virtio-rng-pci \
>    -bios /usr/lib/riscv64-linux-gnu/opensbi/generic/fw_dynamic.bin \
>    -drive if=pflash,format=raw,unit=1,file=data.ubi
>
> # In U-Boot
> uib part nor1
> ubifsmount ubi0:rootfs
> ubifsls
> ls ubi 0:1
>
> Best regards
>
> Heinrich
