Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CE7606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 05:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FH8zEPY9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PP5hysO9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 300238108E;
	Sun,  6 Dec 2026 05:22:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kr4L4-u7Iim2; Sun,  6 Dec 2026 05:22:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C1A0810A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796534526;
	b=aJ/A59zeofF37a9LHCmOdRuA7UdwxA0Q8FXqWRRDB6EgWKRi80sIAUpw7EvQ/naLcN2V
	 NxzGo8/M2KSUmtMPPOwfW5dmaHusBngvqfZdoo5qi1GiSLS7TTI91wKNrJEL2Iw64usy7
	 vH2rtZFGLYrrPzzCmRf5kkBIFDg0p1Yl8H9sSGQhpvPULt5PuQ9+ognchcA8rp3m/N9eb
	 kV2P2QSxyPq0biWHcfTOqtufW2qPXzgXNfsJsWu/53MvCaxucXXEH/Nqj27lUzebVxxf3
	 U6hEV98u9CTJEldqoOG0G7C3j6zBnAO0jCQnXWsAwGve5Mg3l5cowPZkv+Dk8tcD+vA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796534526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=E2br+QHLxxKAx0/uF+pPAi2RUxHnrhhpy8Cz5KIKE44=;
	b=MP7V+fmBw6qNPJQPPHuR/o+waJHLZ9ktZPcgWTF/qFvInH1Rrd2qgR5Qq2ByHHsggKRy
	 /nKFxEHMKYzYectocQBM1+1m+qaXRvXZZNvlZEe4DaK6+d6cmEpdtvWYCNC1lDNUSY0Yz
	 OU6N0DjA1o7NBeTlvw2zVh4M7nEwKp7P/dy/Zvt7Hzgi1m8EbIK9TcoRmHfE96SG7zLqY
	 FsLoZWsI4zTqJw6PwR5a0H6dDUBBW8hBREggFdwHTaefZ3mRgndq4YsZV+KRTdMhst6+E
	 ouvhItU5HilGwhQRV8pF8+CDQ/EvyS2GwsLK80sm9lqUM/6BpiCIhUz1UjWf8RUKtig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796534526;
	bh=E2br+QHLxxKAx0/uF+pPAi2RUxHnrhhpy8Cz5KIKE44=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FH8zEPY9SxuFhnPQLpS2W6Ox5Gbf7ks0TSZY74GyZeI5tcFcVs7LYA1SheCe55Jnh
	 BltCzQmSHd6KxxwTXO5ljsg74GuJA7LlHcis9ZlNw7kewtU/oZ9SouQvdpy+30xV2Q
	 jmWOZFDVqyGPUwfH3M3g90CQeiLNFhzLG54KLMvLRF+rozu2loyTuPRzriuXENe1Ui
	 451Q1YMcrvCL+iQ4proNgK3vicBTbHKmbNvrjRa3gkP5gH3Hg/W1bG8JPKpTzSHSJM
	 UHZi9cNQwWrgGiny5eiIaBObEVZUaht0dRJ+HGYBRpvYaMvzM/mNH3NX88x02H0wGv
	 Rcpe7lEsCNc9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C1A0810A0;
	Sun,  6 Dec 2026 05:22:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FDB4158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 20:19:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 755F86064A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 20:19:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kiM8m1bkSMkS for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 20:19:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 555CF60640
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=valentindeparis10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PP5hysO9
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 555CF60640
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 20:19:45 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5545be0390so42684566b.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 12:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796501984; x=1797106784;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E2br+QHLxxKAx0/uF+pPAi2RUxHnrhhpy8Cz5KIKE44=;
 b=PP5hysO93X6mlaqwpLABVew3tqqST2fnOmTi2DcnpKJrrFLXz8yebARfnT/+H+a7vc
 z5psdXUims9EoRcK9eJOOfVHqsYGKY3QRQ4A61rgqIp2D58j8zTdM0qCnAg3H14o+mt/
 wFkiipi9TGx0JYJxi1Pp/FNXNtim7+6LYE8fDtCUZleJIDqFw6gmKp91ZrakL5O0loEM
 J++d6GbNhXvrhgVbz87vmoYkKz58kSIOK7t6VHa45qXw9R7XJYW7YuV/d9BKioVl6ItG
 FB9DR4Dcew9ahpXfr+HJ+429YPqcO5Ns/m9BpAZ9MOXN3SrrYqwB8dDCLB2qhRDl8Xsn
 bYwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796501984; x=1797106784;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E2br+QHLxxKAx0/uF+pPAi2RUxHnrhhpy8Cz5KIKE44=;
 b=MfJ7IubQhnjuyONQYQV2t7Z+e61FQULDuc6vFMLao7sOY3lIIzw4ERdNW4NB9Y11+e
 d7x79Sc4cXiKu/jkPEpNfneFCQw2rRQL/cuhrtPatKOxNIsHseRHCY+o7l1ry/PhOigE
 oeHScf615IqvWzzbHsPaJbZi/25QUnkHtFXvHslNAdBqIw3gbjdtmqYq3PI1phmVtc5G
 NRUUK/a7udw8r3f4tWjhZ5MQQ5wFvkcrC8hIcsNABLvK4wG9Lk8XOIlFk/PQjxiRQXok
 PgNNy2j0dWCaS83RPJIYEkNM5mLj6xK3M7GWWhAf38NkrpVWArhU8cHil1gKx1Rquzdh
 uihQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGnvHOZP/9nxvzyTGucpg3wklBiDDnBrLxkUy8l4PkOVS+VNYqst6FNzgj+vsNaeBGuca4iUVo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8XraMurG4hhgX2uYH45tdQt3PKtVIGeF1SogBMHfPKwoXkbORw
 M7tCCJdT6onh5JWeNwr7znDr6T6xfGiuqsFvQ6SJcSaAczB0mPVKI7Ipbpgon9lFnzRDnHoGjbl
 GKkCFQp+V0SQ2Qoysmm0wIbeAQ0Z6Ln0+JClTWuo=
X-Gm-Gg: AZFdTZe/T9fg9IUThNASGPZwsvSijHIhrl6ykjX9+op3WJ4cMkfLmO99AcTGQ2lwBIQ
 ZI9l86nuSbmGjGLTQVMu0hKwqJwKOfSWOn19QZnNVd3Qne8wp2ZunVq+J6MxVzdjzr6fK2poYQ+
 6JJzTO+lOCfTcZGP0T0zLha09iZ1MhugPmtkjjOFiZ7rnyFFcyuuAGWXjWscSJXPjtUapZhUi3w
 v7wG+hrliELDTZ9mfUWS7XYVpia9d2YqkzrJS7MuqXcY/YCpC1GlYZSsZqFLt3vZmY0cBZapQps
 BTeI1dWBo84sxwQfQe25YstvNa+ILEnN+C9hysZ5uV3aWWzet7vUTHSZXbf0jDtFM0dksSPU8zj
 yyu31VJ+IbkpnFR8tTUAeSoAmdOU5aoPYDDXXIrtoX56B0gy0KtXD2TX7/k2TKXoCEy+x
X-Received: by 2002:a17:907:fd17:b0:c46:6a50:40c2 with SMTP id
 a640c23a62f3a-c52624b710amr372407466b.39.1796501983851; Sat, 05 Dec 2026
 12:19:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: valentin deparis <valentindeparis10@gmail.com>
Date: Sat, 5 Dec 2026 21:19:32 +0100
X-Gm-Features: Aa3M54r7Wa62yg4VCYDZyJ7Zk_FCXF025sG_VlpzqbAKwULeNjiaCil9xSwt5PI
Message-ID: <CAGHjZPY0AW0drk3nLuiHz0cuA7qOr0A=8L7p2-qOSjxAoyf2NA@mail.gmail.com>
Subject: Re: Pull request: rpi-2027.01
To: pbrobinson@gmail.com
Cc: trini@konsulko.com, u-boot@lists.u-boot-project.org
Content-Type: multipart/alternative; boundary="00000000000095fa140661e8b656"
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

--00000000000095fa140661e8b656
Content-Type: text/plain; charset="UTF-8"

Hi Peter and Tom,

I tested the Raspberry Pi NVMe changes in U-Boot main at commit
3257d2b37be49c8570b31c0f56adfef15671f76b.

Hardware: Raspberry Pi 5, SunFounder Pironman 5, and an internal
WD_BLACK SN770 1 TB NVMe SSD (PCI ID 15b7:5017), using the original
PCIe ribbon cable.

With my earlier v2026.10-based diagnostic build, U-Boot detected
the PCI device, but the NVMe scan returned -110. The timeout
occurred on administrative opcode 0x09 (Set Features), queue 0.

For the new test, I built upstream main without source patches,
using rpi_arm64_defconfig and a custom CONFIG_PREBOOT( see below). The Pi
started U-Boot from a microSD card with these config.txt settings:

    dtparam=pciex1
    dtparam=pciex1_gen=1

The relevant U-Boot commands were:

    pci enum
    nvme scan
    fatload nvme 0:1 ${kernel_addr_r} kernel_2712.img

The preboot script wrote main-kernel-ok.txt to the microSD only
after fatload succeeded. That marker was present, confirming that
U-Boot could read kernel_2712.img from the internal SN770.

The subsequent Linux check reported:

    uname -r: 6.18.65+rpt-rpi-2712
    findmnt -no SOURCE /: /dev/mmcblk0p2

The confirmed result is successful NVMe kernel-image loading in
U-Boot. A full Linux boot with the root filesystem on NVMe is confimed with
this setup.

when rebooted we confirm with :findmnt -no SOURCE / pointed to
*/dev/nvme0n1p2*

here is the make instruction, with  CUSTOM_PREBOOT that make me succeed:

cd ~/u-boot-main-pi5

sed -i -E '/^(CONFIG_(PREBOOT|CMD_BOOTI|CMD_PART|GZIP)=|#
CONFIG_(CMD_BOOTI|CMD_PART|GZIP) is not set$)/d' .config

cat >> .config <<'EOF'
CONFIG_CMD_BOOTI=y
CONFIG_CMD_PART=y
CONFIG_GZIP=y
CONFIG_PREBOOT="for dev in 0 1; do if fatload mmc ${dev}:1 ${scriptaddr}
probe-in.txt; then setenv probe_size ${filesize}; pci enum; nvme scan; if
part uuid nvme 0:2 nvme_root && fatload nvme 0:1 ${kernel_addr_r}
kernel_2712.img; then setenv kernel_comp_addr_r 0x18000000; setenv
kernel_comp_size ${filesize}; if fatload nvme 0:1 ${ramdisk_addr_r}
initramfs_2712; then setenv initrd_size ${filesize}; fatwrite mmc ${dev}:1
${scriptaddr} nvme-boot-ready.txt ${probe_size}; setenv bootargs
root=PARTUUID=${nvme_root} rootfstype=ext4 rootwait rw console=tty1; booti
${kernel_addr_r} ${ramdisk_addr_r}:${initrd_size} ${fdt_addr}; fatwrite mmc
${dev}:1 ${scriptaddr} nvme-boot-returned.txt ${probe_size}; fi; fi; break;
fi; done"
EOF

make olddefconfig &&
grep -x 'CONFIG_CMD_BOOTI=y' .config &&
make -j2 &&
cp u-boot.bin u-boot-main-nvme-boot.bin

Thanks,
Valentin

in reply to :
 --in-reply-to='CALeDE9Nx3heHufjQ0Y+JyVYXL=
5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com'

--00000000000095fa140661e8b656
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi Peter and Tom,<br><br>I tested the Ras=
pberry Pi NVMe changes in U-Boot main at commit<br>3257d2b37be49c8570b31c0f=
56adfef15671f76b.<br><br>Hardware: Raspberry Pi 5, SunFounder Pironman 5, a=
nd an internal<br>WD_BLACK SN770 1 TB NVMe SSD (PCI ID 15b7:5017), using th=
e original<br>PCIe ribbon cable.<br><br>With my earlier v2026.10-based diag=
nostic build, U-Boot detected<br>the PCI device, but the NVMe scan returned=
 -110. The timeout<br>occurred on administrative opcode 0x09 (Set Features)=
, queue 0.<br><br>For the new test, I built upstream main without source pa=
tches,<br>using rpi_arm64_defconfig and a custom CONFIG_PREBOOT( see below)=
. The Pi<br>started U-Boot from a microSD card with these config.txt settin=
gs:<br><br>=C2=A0 =C2=A0 dtparam=3Dpciex1<br>=C2=A0 =C2=A0 dtparam=3Dpciex1=
_gen=3D1<br><br>The relevant U-Boot commands were:<br><br>=C2=A0 =C2=A0 pci=
 enum<br>=C2=A0 =C2=A0 nvme scan<br>=C2=A0 =C2=A0 fatload nvme 0:1 ${kernel=
_addr_r} kernel_2712.img<br><br>The preboot script wrote main-kernel-ok.txt=
 to the microSD only<br>after fatload succeeded. That marker was present, c=
onfirming that<br>U-Boot could read kernel_2712.img from the internal SN770=
.<br><br>The subsequent Linux check reported:<br><br>=C2=A0 =C2=A0 uname -r=
: 6.18.65+rpt-rpi-2712<br>=C2=A0 =C2=A0 findmnt -no SOURCE /: /dev/mmcblk0p=
2<br><br>The confirmed result is successful NVMe kernel-image loading in<br=
>U-Boot. A full Linux boot with the root filesystem on NVMe is=C2=A0<span s=
tyle=3D"background-color:transparent">confimed with this setup.=C2=A0</span=
></div><div dir=3D"ltr"><br></div><div dir=3D"ltr">when rebooted we confirm=
 with :<code style=3D"background-color:transparent">findmnt -no SOURCE /  p=
ointed to </code><strong style=3D"background-color:transparent"><code dir=
=3D"ltr">/dev/nvme0n1p2</code></strong></div><div dir=3D"ltr"><br>here is t=
he make instruction, with=C2=A0 CUSTOM_PREBOOT that make me succeed:=C2=A0<=
/div><div dir=3D"ltr"><br></div><div dir=3D"ltr">cd ~/u-boot-main-pi5<br><b=
r>sed -i -E &#39;/^(CONFIG_(PREBOOT|CMD_BOOTI|CMD_PART|GZIP)=3D|# CONFIG_(C=
MD_BOOTI|CMD_PART|GZIP) is not set$)/d&#39; .config<br><br>cat &gt;&gt; .co=
nfig &lt;&lt;&#39;EOF&#39;<br>CONFIG_CMD_BOOTI=3Dy<br>CONFIG_CMD_PART=3Dy<b=
r>CONFIG_GZIP=3Dy<br>CONFIG_PREBOOT=3D&quot;for dev in 0 1; do if fatload m=
mc ${dev}:1 ${scriptaddr} probe-in.txt; then setenv probe_size ${filesize};=
 pci enum; nvme scan; if part uuid nvme 0:2 nvme_root &amp;&amp; fatload nv=
me 0:1 ${kernel_addr_r} kernel_2712.img; then setenv kernel_comp_addr_r 0x1=
8000000; setenv kernel_comp_size ${filesize}; if fatload nvme 0:1 ${ramdisk=
_addr_r} initramfs_2712; then setenv initrd_size ${filesize}; fatwrite mmc =
${dev}:1 ${scriptaddr} nvme-boot-ready.txt ${probe_size}; setenv bootargs r=
oot=3DPARTUUID=3D${nvme_root} rootfstype=3Dext4 rootwait rw console=3Dtty1;=
 booti ${kernel_addr_r} ${ramdisk_addr_r}:${initrd_size} ${fdt_addr}; fatwr=
ite mmc ${dev}:1 ${scriptaddr} nvme-boot-returned.txt ${probe_size}; fi; fi=
; break; fi; done&quot;<br>EOF<br><br>make olddefconfig &amp;&amp;<br>grep =
-x &#39;CONFIG_CMD_BOOTI=3Dy&#39; .config &amp;&amp;<br>make -j2 &amp;&amp;=
<br>cp u-boot.bin u-boot-main-nvme-boot.bin</div><div dir=3D"ltr"><br></div=
><div dir=3D"ltr">Thanks,<br><div>Valentin</div></div><div dir=3D"ltr"><br>=
</div><div>in reply to :</div><div>=C2=A0<span style=3D"background-color:tr=
ansparent">--in-reply-to=3D&#39;CALeDE9Nx3heHufjQ0Y+JyVYXL=3D<a href=3D"mai=
lto:5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com">5f_Y9jpDYyxQS4c0XQXXmQFA@mail.=
gmail.com</a>&#39;=C2=A0</span></div><div dir=3D"ltr"><br></div>
</div>

--00000000000095fa140661e8b656--
