Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C7A606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZU3sTuCO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8E0UZek
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BEF980D16;
	Fri, 11 Dec 2026 10:02:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q8X-nV41fAiW; Fri, 11 Dec 2026 10:02:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A92480C81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983342;
	b=V4EkMQLCHGJSuY1CF6rZ8GVVmJiseHeCnWcVJZVSYaH7FFepQ4J9eI0BM2U66ZAUyyKh
	 fSvEPN9O+ObQ94PWFU9YsImKirfnHaGSmWhQXwGJ9rXKwo8bb/iFdzQHHmUIRtCRuJp6l
	 yBZsxBkLoNqqbei4m6/FAaQfJfUdJdNik/yX1XnwrTLjfGlJQPctg0gRtHlywJnBzR/yB
	 RovF0+GxgllKaH7ODlAZu+kV7XVDo9fraqP2lwtmVb07wrklq08t8RMTz8C3kPijKhZWk
	 wyCVAVyp8KhaNj9oEi7Wpi/RtgnXgj2Qz7mwOm7vguMguqrm+aLjjO9tV8aN2xFQl4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XOzZ4QTSCrTAJsBeC0zYBLEDDDsY66MBUE8amgWokM8=;
	b=NPRBEUC7uuZHpku7O4FGy0l7/P08zyv1BDwb76qKCPuANSeARt9pPW7O7suGzJbBDCiQ
	 5bgqeR3UptZS4RP3lG5nAKoKTi1MNyYFaApoICVRy5Tl1OiIBrHL1hqvtJzmR68QnIaIb
	 FgLlFqMOzwFrArmau61rkx+Rj3ybCFpBcz3y6FAWb+WJQyFPiZ0smpmEeYn0XU+qW1ftT
	 rbq4/CgydrpaLv7xeVg39ErAq793KKImUWeKxfzo1BCB+eIrfhIJhP5f4AoKpbD4kL50t
	 sUqkMWCvdXE3wXRwa5bO7Q67J5Lp5HTh21gjlQCQTAgNWi2hBYD+RPNIJ5RrjXajTsg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8E0UZek;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983342;
	bh=XOzZ4QTSCrTAJsBeC0zYBLEDDDsY66MBUE8amgWokM8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZU3sTuCOZeI72uNBNhXUJhzP44h48ZjkJA8SLcdq9ufRvZohfqa9M5SWtQa3HRUls
	 Ho6Sf/92QFGms/TvQwrUUHpRmUMbtqxsogzeJKewYvVLIV5LvsK5Tl976rJbPUWx4k
	 MsCDNVimIe+ElI2suxHuxBvOKz4VSFW0GkyVB+zzghW87dvYUqdAdGaITpDJQz7Nfd
	 a53jKe5MpGvdd4v6gzBAlc8KzYOY7Cb4SkJpCCbpHfVnmzDCwhbhnoliXDhqWfOf3V
	 7F3ewvJpBR+aTzA6dq2FXXpMJLMsn0QxzMWDq8FehjtGLtT7Tp1WUM9SFYGUSmj+CF
	 FzSCQTowHfmFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A92480C81;
	Fri, 11 Dec 2026 10:02:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 262D92FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:02:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1810A80C81
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kVO482d6Qb1Z for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:02:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 18A0D80BF3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22c; helo=mail-lj1-x22c.google.com;
 envelope-from=pbrobinson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=G8E0UZek
Received: from mail-lj1-x22c.google.com (mail-lj1-x22c.google.com
 [IPv6:2a00:1450:4864:20::22c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 18A0D80BF3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:02:19 +0000 (UTC)
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-3b008db1662so5384541fa.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796983337; x=1797588137;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XOzZ4QTSCrTAJsBeC0zYBLEDDDsY66MBUE8amgWokM8=;
 b=G8E0UZekD8SCphrNwZbQhB39n0pzsCEKY5b6tjgCiF1GYvLTT+yKXYGXN2FqcTLtwJ
 kIiTFwMDG4QP9uCnwPtHNadNIG50pXdho8xVg0L3G8qEStQ+3yNUHkgOZM7RtlMbbEr6
 kYvG+3qCTS0HXl8AFTgztieivo9a5s7zkoQ71WgQCpgMDKatC2XKlCa0yqCUiHkrPlf7
 UDDwXWOd/wMYVg8X5h6qGFGq8+eDk7PapD0oSdsNL/zhtMTwwPjEd3y1mYmr2ueYN+UV
 5nN8t/5VqrWq2CdjOp62ToIx0BjYwdV3H9d8lxmpRUiiKqgRVlhkpvZY50ytUns+IRiJ
 uZWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983337; x=1797588137;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XOzZ4QTSCrTAJsBeC0zYBLEDDDsY66MBUE8amgWokM8=;
 b=WNxi6Oj3dPVdi6ytaJdwGSbiGSQIZC57hFSgkc/TYdiEjz2Kk5LTFJSW05jhVXWo3K
 HC7FJXzleU8YpTLGdvNosKf1jSnZIUDhROJq80Gyg2Lu49JPQOkOAO/BC0SKoAI0y0J1
 dbgLpPxsuT08mGaYB2+GC6Guo4W3tIPjqY6bo3aykWJRVrfY5zdwAYFsHOCuQNuDpLBd
 D8Y+E1nBi8VeonX4iKSNS2HGuxdquQEFTFCz5Ge/HJyP4mz30H9h0IgnO0p+WUh0Nx8F
 r7GKVA6vJrHfomLXPy8Ze4U0/JldQRSaCYHX1yphsJ/VjuqiSoB29nFsYnFMwpGbfzwE
 4oLw==
X-Forwarded-Encrypted: i=1;
 AL+hErFoAwMfFJ+16WTQtHZWOIATlaYXI9ZHSJV0vgyM8bpsSu+oB4Mb2Tah7JLlhwrmSSAWOVGAE0M=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHp4uhyt+If019eY4xl5rnafBilJ3o/WjP8CWPwxDYgJ3TuM8L2
 61kx4X7WMYwFq17vV5RYZlSDMb2v6geHjsVVuvK2pSjY2sy8L6bn6Ii1oqVaka1xmQPT/wjSr8a
 BocvFpjDFNK29EBrV9wXi032WTokMQJjCpbsV
X-Gm-Gg: AZFdTZd/vp2O8kIswuaeUuECeWSMf4s70R9v6FA8cdbLQ6UaS0Mj7aYT27R57vyeXLo
 YM7IQZa6XOO9mQs/gnaqPb3+fJUT75yYQElTw7L1W9SD9fs+6dC99lvP1bDhlF3Z7tt9ckeu8fF
 MytZ4PZnPJCnBD6QCqMmB5Z02Ay9XwDieUcpUNzJmPJ5Vs+AgbCz1ZkZ1AYaX+8cfur00XLHXfs
 4vmJfLeU+eGxVfQB0Nj2kVi+J2LzWRG1pz76xNwT+kbbNgQWqZObH0hdX5v9NgFiNz2FRyLQXBk
 Dcbq/X6EEt8b6CRdKgJWSHzf09WaSoeLyW9lKad9t0Xw5N3FfHCm1cHYkVkkFlEv8Op2DlmCFL3
 2sUQvumrxepkoinxpRsgrGrZLPpU274qGH5YfH7eCAFem0GE/O8k+2fVB1yDF+SjqyfnZyw9V9g
 A9C9QHDWnl7WMgP1n6vWYwJq1YYGDc2uTi8i4+Qf4vdvMvgXQmR9uIhL3wiTOm/Ey12LnG52X3+
 o2Lafn6CLfkanxNoCxLQ7xk0UKlpOXDssc=
X-Received: by 2002:a05:651c:895:b0:3b0:2d53:bf96 with SMTP id
 38308e7fff4ca-3b30cabad58mr2614821fa.4.1796983337245; Fri, 11 Dec 2026
 02:02:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAGHjZPY0AW0drk3nLuiHz0cuA7qOr0A=8L7p2-qOSjxAoyf2NA@mail.gmail.com>
In-Reply-To: <CAGHjZPY0AW0drk3nLuiHz0cuA7qOr0A=8L7p2-qOSjxAoyf2NA@mail.gmail.com>
From: Peter Robinson <pbrobinson@gmail.com>
Date: Fri, 11 Dec 2026 10:02:03 +0000
X-Gm-Features: Aa3M54ojSrnhcKvl2xgvtXeMvJnu_g6z7SJQPbFndkp7eLFgJmLwEqTvnwu64gc
Message-ID: <CALeDE9ORzczMiLT9931ZKe632kcT8Z90XYBW5afaKsx1YQB7CA@mail.gmail.com>
Subject: Re: Pull request: rpi-2027.01
To: valentin deparis <valentindeparis10@gmail.com>
Cc: trini@konsulko.com, u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Valentin,

> I tested the Raspberry Pi NVMe changes in U-Boot main at commit
> 3257d2b37be49c8570b31c0f56adfef15671f76b.
>
> Hardware: Raspberry Pi 5, SunFounder Pironman 5, and an internal
> WD_BLACK SN770 1 TB NVMe SSD (PCI ID 15b7:5017), using the original
> PCIe ribbon cable.

I'm not sure what the context of the ribbon cable is here

> With my earlier v2026.10-based diagnostic build, U-Boot detected
> the PCI device, but the NVMe scan returned -110. The timeout
> occurred on administrative opcode 0x09 (Set Features), queue 0.
>
> For the new test, I built upstream main without source patches,
> using rpi_arm64_defconfig and a custom CONFIG_PREBOOT( see below). The Pi
> started U-Boot from a microSD card with these config.txt settings:

Why do you need a uSD card? It should be able to boot directly from the NVM=
E.

>     dtparam=3Dpciex1
>     dtparam=3Dpciex1_gen=3D1

Why do you use these parameters?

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
> U-Boot. A full Linux boot with the root filesystem on NVMe is confimed wi=
th this setup.

So it works? Sorry I'm not sure what you're reporting here.

> when rebooted we confirm with :findmnt -no SOURCE / pointed to /dev/nvme0=
n1p2
>
> here is the make instruction, with  CUSTOM_PREBOOT that make me succeed:
>
> cd ~/u-boot-main-pi5
>
> sed -i -E '/^(CONFIG_(PREBOOT|CMD_BOOTI|CMD_PART|GZIP)=3D|# CONFIG_(CMD_B=
OOTI|CMD_PART|GZIP) is not set$)/d' .config
>
> cat >> .config <<'EOF'
> CONFIG_CMD_BOOTI=3Dy
> CONFIG_CMD_PART=3Dy
> CONFIG_GZIP=3Dy
> CONFIG_PREBOOT=3D"for dev in 0 1; do if fatload mmc ${dev}:1 ${scriptaddr=
} probe-in.txt; then setenv probe_size ${filesize}; pci enum; nvme scan; if=
 part uuid nvme 0:2 nvme_root && fatload nvme 0:1 ${kernel_addr_r} kernel_2=
712.img; then setenv kernel_comp_addr_r 0x18000000; setenv kernel_comp_size=
 ${filesize}; if fatload nvme 0:1 ${ramdisk_addr_r} initramfs_2712; then se=
tenv initrd_size ${filesize}; fatwrite mmc ${dev}:1 ${scriptaddr} nvme-boot=
-ready.txt ${probe_size}; setenv bootargs root=3DPARTUUID=3D${nvme_root} ro=
otfstype=3Dext4 rootwait rw console=3Dtty1; booti ${kernel_addr_r} ${ramdis=
k_addr_r}:${initrd_size} ${fdt_addr}; fatwrite mmc ${dev}:1 ${scriptaddr} n=
vme-boot-returned.txt ${probe_size}; fi; fi; break; fi; done"
> EOF
>
> make olddefconfig &&
> grep -x 'CONFIG_CMD_BOOTI=3Dy' .config &&
> make -j2 &&
> cp u-boot.bin u-boot-main-nvme-boot.bin
