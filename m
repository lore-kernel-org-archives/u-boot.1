Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B01606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 05:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JvltKWTH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeEwVnO/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87B2440643;
	Sun,  6 Dec 2026 05:22:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nfh4ELt2sQh6; Sun,  6 Dec 2026 05:22:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A0354063A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796534528;
	b=g738UIn+Rmei8WD4cuOBfzKYpxbnUm4LjseeSTCsa2rwMDHcm7Gn7Ik1HNY6AxIqM8jz
	 eaJ8g4+mG2WA7ipBYBD+jHr/jYsXLpr1e9Ub9pnNnTRb7lQ2QG1iN80HBfhE2V12LCiQg
	 36fNI0FgsvzRD5RirQeJOgRlQbQLL1H7rRu9fIYdWL9JC5zyMjG6YovKCM7FqsHTjH+4M
	 y8U95bUHwJfbtZ9TD3mt7k2K6MU7C6a9R9tnneUDDPY8GZeHDcstyUCCxk47Mw/UnWtKN
	 T/xTUVpBA/AcKgqdxZ/HxDOYTaqY/d3U5k5a6UkhQG3Rmm60KlWlwq/9Oseql4njdhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796534528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JKdX0dnPgfL4ydrGNrl/iUXYW4Sxi63pYq2oEm15v6k=;
	b=qYdX5Ey0Dyqjtu84ZUI5lDrQj1GJclYdLgJVxzHWqXWsD0k8dZtB8fsiQYOhyd56p8z+
	 JQOAgmsTdEchGV9f5oMrHzLpx/qQGSIKEZGPMc3k7R6Rt+gmXWHLc375l/TdxajBQ8abS
	 AnuSVALiqlON1Wm00infmn4d9WvgnuhBu3ln72K/53e3b2nVlShuuOG4h2FViIsey1heN
	 cRqkgpqVxTKka5bcqWT/AtO8STUdSBDbAwNqBVqFDGyQFMLmGLyjVWybIbGlU2jHCQGwF
	 t//9dhwZVYY5Wo+lPKq+xBVICx1IPTu+b1ouLbDZpn5JGB+ha617XELx+vwVegcxrGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796534528;
	bh=JKdX0dnPgfL4ydrGNrl/iUXYW4Sxi63pYq2oEm15v6k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JvltKWTHbB2EkiycoVscbQNQDPe6WlQ2iG7jPesMpIhuRtPnfQRB28h5rnpbAyl4x
	 Zpy6XzatAt4x9p/f+qLYGYUbppNEuEvFXDIosrna+gTJ/qFV3sk0v1dvWgC9gW6D+5
	 fnHLd2OV9/IDvTiQkPLgPIXUfYxa8RwU2hPACIH9Lc1WvV0tb0v350SQn5qQmLBATz
	 G775r51uupzQaVeY3djZUt6n440Zf3ZkK5PlwbqasgOwJOxx7phjqq/yJX/AtmGA96
	 oOgJlixu8E2XpIl3gCrCg9ANLurPT5UP5WqP5NV8VyyV4g9/vQdbJjfFeByNo+LzcR
	 N/g/CycyW7pkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A0354063A;
	Sun,  6 Dec 2026 05:22:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A40BB2A8
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:03:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 95D2780E61
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:03:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9k0sYnSvVSJx for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 21:03:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4EE9A80DD1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=valentindeparis10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=KeEwVnO/
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4EE9A80DD1
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:03:21 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so62493266b.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 13:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796504600; x=1797109400;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JKdX0dnPgfL4ydrGNrl/iUXYW4Sxi63pYq2oEm15v6k=;
 b=KeEwVnO/l5sOIb4zKxrztT+piYPhVSGKRW0YCVsOUmjsyuHqEYLsT4RHguw0Flit6U
 +BZhZRmWeG6O5xauVQqlIagUePiouMHmhNbrWhe6Eq/tgfMq7+IGt4T8J3iEQFXoWJ/I
 OxggvlYseg3VWLTWBEvucSJ2U84tuoxfrvjwk3EzLBd1YSgBf0E7IgLHnj6yQ9OedSPa
 HwUToOMQnFKRnyxfwAmD3YjwONgdXtv3MrW93f0IGQaCXxKT9xiwZ2YDd3qHwThlkUJz
 +jlD63hxcBqyv6/UxlDhooM0WjQJoe9EJvuPxuwR6LugKEWFyJ01B5veV6NBWn/aZR0M
 oinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504600; x=1797109400;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JKdX0dnPgfL4ydrGNrl/iUXYW4Sxi63pYq2oEm15v6k=;
 b=E4tH5xnzCNplyqjjbiCt5LVM98i1gXJWE71k0Kh0EKiabkruRmgxQu01JXPzGy72AM
 A+sFmsrE9heu2eBJH2UcO8ShO0Qwmsrm661P1Cj10P4xK7Q0FWDx5YqAK+TsEfWboVwe
 ZEdFOYXR3UYWRimXtvDAw40vXskGC39ts2ZI/5sOCdMmH9YzVsIjHtdbPS72dBig+D0o
 kDvMDasQ5Xf7l8OZlRMkq8vjZ9ZajrbAV+rQNVAOHHtOSrSTILKtTUKNoN4b3vZF2xmu
 H9+EsEeEQQ7LcLXASbNMF/n1N/DmTOKjSoiRYhrMOstkGSEu44yvOnbzqrDaNG1tdYNy
 S0Ig==
X-Forwarded-Encrypted: i=1;
 AL+hErH2h4G/YCnfOOmRKUwX9qWD+iIUQ2ULEQOOFZh6J1Ky+sHKHr5IUI/Qwh9ZPBTYqblPVXqXVdU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH1RIKxoSbI87x5ScabWFGxi7kBsx3o946B/aueOS7Zr8KFa2Z1
 tErkoCfgYKkSH2iYeRKtmBD4L8EDkbbdxFUfILt6DeCclV2Ly8Rqo0i3hjk9mBeH9lS+YgwhibC
 YhdI0DI24kxk7FmYXubLiJjKm582HQV7KqZhmnHY=
X-Gm-Gg: AZFdTZf58xcDFlfbseDwRLdCZ/5+UyyN5S78v8H6zzxq8iO9+himzoxVx4vg9Z/CFdi
 erkqqPY1KHH0CaKjvFVkxVDg5nL0TRqcOJqnI+iqKZsUzjBo95W13tXzA3dL8Y3HctI8rBlqeVd
 4SVAkM10jF8wxR44KYbauvDUZMO+g1M922tnBS4n+PNeUF83F53b2JUGVEgSg1KVtcFy0gdVKAQ
 bgijq16EW8dHjExgUxpwNHf10GjHq/KZ86s8Hf+JNPTUqeWuScb3zHBSRV3MTJPFYVI25B++D+2
 r9zKocnj61c4R8lSqghPlF2c63HiRjRBqQJkP3tA8PupWv8PGlAEo8dQ5v52Z37qMyEvgFdXefd
 1cfgcVjSWt1pPPv6HCExQlQ/YoGU7lTIWxiEaE+xM5v1ybD3U9lSukEWCC3zd+et6la9a
X-Received: by 2002:a17:907:3ea1:b0:c52:3373:80bb with SMTP id
 a640c23a62f3a-c5261a3b450mr392670166b.6.1796504600015; Sat, 05 Dec 2026
 13:03:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAGHjZPY0AW0drk3nLuiHz0cuA7qOr0A=8L7p2-qOSjxAoyf2NA@mail.gmail.com>
In-Reply-To: <CAGHjZPY0AW0drk3nLuiHz0cuA7qOr0A=8L7p2-qOSjxAoyf2NA@mail.gmail.com>
From: valentin deparis <valentindeparis10@gmail.com>
Date: Sat, 5 Dec 2026 22:03:07 +0100
X-Gm-Features: Aa3M54p2ImuLsN95-hESJyxodKhJ3A0RMPqe3TkroPbS9q4kPkcXuF7eUJHZcWw
Message-ID: <CAGHjZPYksFfs=ZiOHFxmb=Vc8uAxjDo1OEciE6NNMkH8E=uLiA@mail.gmail.com>
Subject: Re: Pull request: rpi-2027.01
To: pbrobinson@gmail.com
Cc: trini@konsulko.com, u-boot@lists.u-boot-project.org
Content-Type: multipart/alternative; boundary="0000000000008577e20661e952ad"
X-Mailman-Approved-At: Sun, 06 Dec 2026 05:22:04 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008577e20661e952ad
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Peter and Tom,

cleaned config_preboot which i have also tested and works:
CONFIG_PREBOOT=3D=E2=80=9Cpci enum; nvme scan; if part uuid nvme 0:2 nvme_r=
oot &&
fatload nvme 0:1 ${kernel_addr_r} kernel_2712.img; then setenv
kernel_comp_addr_r 0x18000000; setenv kernel_comp_size ${filesize}; if
fatload nvme 0:1 ${ramdisk_addr_r} initramfs_2712; then setenv initrd_size
${filesize}; setenv bootargs root=3DPARTUUID=3D${nvme_root} rootfstype=3Dex=
t4
rootwait rw console=3Dtty1; booti ${kernel_addr_r}
${ramdisk_addr_r}:${initrd_size} ${fdt_addr}; fi; fi=E2=80=9D

best regards
valentin

Le sam. 5 d=C3=A9c. 2026 =C3=A0 21:19, valentin deparis <valentindeparis10@=
gmail.com>
a =C3=A9crit :

> Hi Peter and Tom,
>
> I tested the Raspberry Pi NVMe changes in U-Boot main at commit
> 3257d2b37be49c8570b31c0f56adfef15671f76b.
>
> Hardware: Raspberry Pi 5, SunFounder Pironman 5, and an internal
> WD_BLACK SN770 1 TB NVMe SSD (PCI ID 15b7:5017), using the original
> PCIe ribbon cable.
>
> With my earlier v2026.10-based diagnostic build, U-Boot detected
> the PCI device, but the NVMe scan returned -110. The timeout
> occurred on administrative opcode 0x09 (Set Features), queue 0.
>
> For the new test, I built upstream main without source patches,
> using rpi_arm64_defconfig and a custom CONFIG_PREBOOT( see below). The Pi
> started U-Boot from a microSD card with these config.txt settings:
>
>     dtparam=3Dpciex1
>     dtparam=3Dpciex1_gen=3D1
>
> The relevant U-Boot commands were:
>
>     pci enum
>     nvme scan
>     fatload nvme 0:1 ${kernel_addr_r} kernel_2712.img
>
> The preboot script wrote main-kernel-ok.txt to the microSD only
> after fatload succeeded. That marker was present, confirming that
> U-Boot could read kernel_2712.img from the internal SN770.
>
> The subsequent Linux check reported:
>
>     uname -r: 6.18.65+rpt-rpi-2712
>     findmnt -no SOURCE /: /dev/mmcblk0p2
>
> The confirmed result is successful NVMe kernel-image loading in
> U-Boot. A full Linux boot with the root filesystem on NVMe is confimed
> with this setup.
>
> when rebooted we confirm with :findmnt -no SOURCE / pointed to
> */dev/nvme0n1p2*
>
> here is the make instruction, with  CUSTOM_PREBOOT that make me succeed:
>
> cd ~/u-boot-main-pi5
>
> sed -i -E '/^(CONFIG_(PREBOOT|CMD_BOOTI|CMD_PART|GZIP)=3D|#
> CONFIG_(CMD_BOOTI|CMD_PART|GZIP) is not set$)/d' .config
>
> cat >> .config <<'EOF'
> CONFIG_CMD_BOOTI=3Dy
> CONFIG_CMD_PART=3Dy
> CONFIG_GZIP=3Dy
> CONFIG_PREBOOT=3D"for dev in 0 1; do if fatload mmc ${dev}:1 ${scriptaddr=
}
> probe-in.txt; then setenv probe_size ${filesize}; pci enum; nvme scan; if
> part uuid nvme 0:2 nvme_root && fatload nvme 0:1 ${kernel_addr_r}
> kernel_2712.img; then setenv kernel_comp_addr_r 0x18000000; setenv
> kernel_comp_size ${filesize}; if fatload nvme 0:1 ${ramdisk_addr_r}
> initramfs_2712; then setenv initrd_size ${filesize}; fatwrite mmc ${dev}:=
1
> ${scriptaddr} nvme-boot-ready.txt ${probe_size}; setenv bootargs
> root=3DPARTUUID=3D${nvme_root} rootfstype=3Dext4 rootwait rw console=3Dtt=
y1; booti
> ${kernel_addr_r} ${ramdisk_addr_r}:${initrd_size} ${fdt_addr}; fatwrite m=
mc
> ${dev}:1 ${scriptaddr} nvme-boot-returned.txt ${probe_size}; fi; fi; brea=
k;
> fi; done"
> EOF
>
> make olddefconfig &&
> grep -x 'CONFIG_CMD_BOOTI=3Dy' .config &&
> make -j2 &&
> cp u-boot.bin u-boot-main-nvme-boot.bin
>
> Thanks,
> Valentin
>
> in reply to :
>  --in-reply-to=3D'CALeDE9Nx3heHufjQ0Y+JyVYXL=3D
> 5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com'
>
>

--0000000000008577e20661e952ad
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Peter and Tom,</div><div><br></div>c<span style=3D=
"background-color:transparent">leaned config_preboot which i have also test=
ed and works:=C2=A0</span><div><div><span style=3D"font-family:Arial,sans-s=
erif;font-size:16px;font-variant-ligatures:none">CONFIG_PREBOOT=3D=E2=80=9C=
pci enum; nvme scan; if part uuid nvme 0:2 nvme_root &amp;&amp; fatload nvm=
e 0:1 ${kernel_addr_r} kernel_2712.img; then setenv kernel_comp_addr_r 0x18=
000000; setenv kernel_comp_size ${filesize}; if fatload nvme 0:1 ${ramdisk_=
addr_r} initramfs_2712; then setenv initrd_size ${filesize}; setenv bootarg=
s root=3DPARTUUID=3D${nvme_root} rootfstype=3Dext4 rootwait rw console=3Dtt=
y1; booti ${kernel_addr_r} ${ramdisk_addr_r}:${initrd_size} ${fdt_addr}; fi=
; fi=E2=80=9D</span></div></div><div><span style=3D"font-family:Arial,sans-=
serif;font-size:16px;font-variant-ligatures:none"><br></span></div><div><sp=
an style=3D"font-family:Arial,sans-serif;font-size:16px;font-variant-ligatu=
res:none">best regards</span></div><div><span style=3D"font-family:Arial,sa=
ns-serif;font-size:16px;font-variant-ligatures:none">valentin</span></div><=
/div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" =
class=3D"gmail_attr">Le=C2=A0sam. 5 d=C3=A9c. 2026 =C3=A0=C2=A021:19, valen=
tin deparis &lt;<a href=3D"mailto:valentindeparis10@gmail.com">valentindepa=
ris10@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">Hi Peter and =
Tom,<br><br>I tested the Raspberry Pi NVMe changes in U-Boot main at commit=
<br>3257d2b37be49c8570b31c0f56adfef15671f76b.<br><br>Hardware: Raspberry Pi=
 5, SunFounder Pironman 5, and an internal<br>WD_BLACK SN770 1 TB NVMe SSD =
(PCI ID 15b7:5017), using the original<br>PCIe ribbon cable.<br><br>With my=
 earlier v2026.10-based diagnostic build, U-Boot detected<br>the PCI device=
, but the NVMe scan returned -110. The timeout<br>occurred on administrativ=
e opcode 0x09 (Set Features), queue 0.<br><br>For the new test, I built ups=
tream main without source patches,<br>using rpi_arm64_defconfig and a custo=
m CONFIG_PREBOOT( see below). The Pi<br>started U-Boot from a microSD card =
with these config.txt settings:<br><br>=C2=A0 =C2=A0 dtparam=3Dpciex1<br>=
=C2=A0 =C2=A0 dtparam=3Dpciex1_gen=3D1<br><br>The relevant U-Boot commands =
were:<br><br>=C2=A0 =C2=A0 pci enum<br>=C2=A0 =C2=A0 nvme scan<br>=C2=A0 =
=C2=A0 fatload nvme 0:1 ${kernel_addr_r} kernel_2712.img<br><br>The preboot=
 script wrote main-kernel-ok.txt to the microSD only<br>after fatload succe=
eded. That marker was present, confirming that<br>U-Boot could read kernel_=
2712.img from the internal SN770.<br><br>The subsequent Linux check reporte=
d:<br><br>=C2=A0 =C2=A0 uname -r: 6.18.65+rpt-rpi-2712<br>=C2=A0 =C2=A0 fin=
dmnt -no SOURCE /: /dev/mmcblk0p2<br><br>The confirmed result is successful=
 NVMe kernel-image loading in<br>U-Boot. A full Linux boot with the root fi=
lesystem on NVMe is=C2=A0<span style=3D"background-color:transparent">confi=
med with this setup.=C2=A0</span></div><div dir=3D"ltr"><br></div><div dir=
=3D"ltr">when rebooted we confirm with :<code style=3D"background-color:tra=
nsparent">findmnt -no SOURCE /  pointed to </code><strong style=3D"backgrou=
nd-color:transparent"><code dir=3D"ltr">/dev/nvme0n1p2</code></strong></div=
><div dir=3D"ltr"><br>here is the make instruction, with=C2=A0 CUSTOM_PREBO=
OT that make me succeed:=C2=A0</div><div dir=3D"ltr"><br></div><div dir=3D"=
ltr">cd ~/u-boot-main-pi5<br><br>sed -i -E &#39;/^(CONFIG_(PREBOOT|CMD_BOOT=
I|CMD_PART|GZIP)=3D|# CONFIG_(CMD_BOOTI|CMD_PART|GZIP) is not set$)/d&#39; =
.config<br><br>cat &gt;&gt; .config &lt;&lt;&#39;EOF&#39;<br>CONFIG_CMD_BOO=
TI=3Dy<br>CONFIG_CMD_PART=3Dy<br>CONFIG_GZIP=3Dy<br>CONFIG_PREBOOT=3D&quot;=
for dev in 0 1; do if fatload mmc ${dev}:1 ${scriptaddr} probe-in.txt; then=
 setenv probe_size ${filesize}; pci enum; nvme scan; if part uuid nvme 0:2 =
nvme_root &amp;&amp; fatload nvme 0:1 ${kernel_addr_r} kernel_2712.img; the=
n setenv kernel_comp_addr_r 0x18000000; setenv kernel_comp_size ${filesize}=
; if fatload nvme 0:1 ${ramdisk_addr_r} initramfs_2712; then setenv initrd_=
size ${filesize}; fatwrite mmc ${dev}:1 ${scriptaddr} nvme-boot-ready.txt $=
{probe_size}; setenv bootargs root=3DPARTUUID=3D${nvme_root} rootfstype=3De=
xt4 rootwait rw console=3Dtty1; booti ${kernel_addr_r} ${ramdisk_addr_r}:${=
initrd_size} ${fdt_addr}; fatwrite mmc ${dev}:1 ${scriptaddr} nvme-boot-ret=
urned.txt ${probe_size}; fi; fi; break; fi; done&quot;<br>EOF<br><br>make o=
lddefconfig &amp;&amp;<br>grep -x &#39;CONFIG_CMD_BOOTI=3Dy&#39; .config &a=
mp;&amp;<br>make -j2 &amp;&amp;<br>cp u-boot.bin u-boot-main-nvme-boot.bin<=
/div><div dir=3D"ltr"><br></div><div dir=3D"ltr">Thanks,<br><div>Valentin</=
div></div><div dir=3D"ltr"><br></div><div>in reply to :</div><div>=C2=A0<sp=
an style=3D"background-color:transparent">--in-reply-to=3D&#39;CALeDE9Nx3he=
HufjQ0Y+JyVYXL=3D<a href=3D"mailto:5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com"=
 target=3D"_blank">5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com</a>&#39;=C2=A0</=
span></div><div dir=3D"ltr"><br></div>
</div>
</blockquote></div>

--0000000000008577e20661e952ad--
