Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF55F606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JZtGvWst;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5PsFmlC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA9DA409BD;
	Wed,  2 Dec 2026 13:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a2rZhATEkkcm; Wed,  2 Dec 2026 13:30:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1DED4405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218256;
	b=crn51xCOwo/t6Hkg/CUfTGm6NZGzZWLJ1HEqKD7Qg+EfW/RXICQriClMdAv4K+vFpWUV
	 v1jGPzBaWefWKzESchGJEsswprXpb7tO90qMy9KEDTI30vDTaBWcU0JTXOqiQESA6/UMT
	 w/usB7Fw4PHhjP600ypX+73EmyzdXt2latzURqiQU1TDbGQZKJlyj3RnSkgWxJp5q4w9I
	 atv6/tNzQd08F75y3/bwpUHJd2ZkBWsqI2c3egQNav3iOjuw1l77tN1xY4dCeKiaPnn9s
	 NwKWmMTHMQBuWIm7AWhmJmra1kto7V9riX6KF6VUoBKNZFu6qdN71WspUpKMvD6ZA4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0L4rlLBqhCgy75/AGI20r0zDFcHWdvxqsB+plVktx9U=;
	b=DZxFVxpIEUu1W92USjnLLUEW6gI0m7fnS3Z//4LHskVKK52DKpHjfvwmG0OGbuTS1GVP
	 CsPFoRd//eAZp44XxGpn0QCGgUJ1bVJhVO18kgk1WKobVwc56nOdpJte73Q+PEWsXhtY2
	 t5Ns2/uV/hREyWgpmSDA4zoEF3hKRbrhgTfkQjAKL2zNDFWAfTIyxFhG1Cat2jq4hnsUN
	 PIp8nXSAfEpR55ljw8v5WvH8jeHU+NW8YyBb/Pag6CDhSjvU2Gl/oFgdagEzDom1V10Mg
	 3Ehc1OFRkSO9qWhckgXu/AAmi4l0n6VEMG/93JiHeCWvzMZr4LBa0Ls/nQG/BLqWHog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218256;
	bh=0L4rlLBqhCgy75/AGI20r0zDFcHWdvxqsB+plVktx9U=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JZtGvWstuo24ielSwo1vdsyPzAA/2r5B3QFkboJbMXwnRrbRqOFiw0mHaxX405HxX
	 0YdXi+lt5/+S6MIX0kLrFJaWJip4ZfCsSYyFcI5fvWA7K62/SWfovGodyNfBQtEimi
	 5jY1pagc0Zwx44qkDRj8aWz0tc2d9uiPlE6eOiy+7gjQGjuLWhv0GVCtnI4DZdJzhw
	 qLrmZS+RUEwu8aaAuQAmJxDFZ84zePI57uHFuIi/nlEkTKtX/CoJmUroJrCAl1RlmR
	 opnXwhGekzBKYNjBI+msX366IkHTZPnQDjPeqIaEDK21UWw7cTjZ3QIBqvIEynZ7tz
	 BPu9HwiDWItcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DED4405A4;
	Wed,  2 Dec 2026 13:30:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C28A3D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:21:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5DBD980F86
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W1h7GhDcZA1y for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 11:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 20CF380F81
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=linmag7@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=h5PsFmlC
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 20CF380F81
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:21:30 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c5126505cb3so1748046866b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 03:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796210488; x=1796815288;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0L4rlLBqhCgy75/AGI20r0zDFcHWdvxqsB+plVktx9U=;
 b=h5PsFmlCTDpXDpFAtn+M8YNoZ7m/9hmeHHTJksmb10y24XHC2Qp83CKEJWVs8HWMqU
 5BNSUzwBAg8KYZLRJrGyTHFSJDGzAEz10lRdfExu7E6KmBNcbyXG1izCooGwNrsux0KP
 +URgeCaWUbXLGa2tjsfuYXOY5WbZrfBxQijWpKDB+B5cPmXej0ul2KQ5Bg67mEz7mEyU
 l/MqwBtIjH1vbrzINT2SqnpIpXZGFZnpzedRgy34c+IQwbhQx7q99bqpzjDVzuaC3Pvk
 9sdQ14wt8d1kRpgbh2cN5M1Mf/Gbhn0iMJfVcx+ab/jlE7AemxbtH15NgyAih5r3nBIM
 hIog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796210488; x=1796815288;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0L4rlLBqhCgy75/AGI20r0zDFcHWdvxqsB+plVktx9U=;
 b=kfW3+qkmrmT61wKP6pupDIVYI9hUmP9s0vNn+91PKKTF2zw+Dxzatmfnk+ViTFgze5
 5OL6b448xbEM6MCtwa7fU2xK2QmA+3QTRY59Glu8z6CgbpDkGTcV8GXXfPduwsg3892D
 qOdNnAUHepfdNBtyjrAM3lp65uKwx5VKwiOsqTU/zxim5YYQVtTWqBvzREjPA3xfWxJG
 AWCZz5SxYUDVJtOVQGQUzfPle9tOKa2mbU85LnmjqBxShHHAsokf9nXcas0qXyKnLPkT
 r0SbL1eop+z++A25h5mwNq/wQYotZQtS8Tgi7h0JFIQJ2jZBcGirLqahANQTnxfZKIDw
 ydRg==
X-Gm-Message-State: APuU4Z/jfwjLgyg10mXuRvYCD+YAvA0h0mb+w14xWawflXR9mugjPIzo
 1zV+K8bgTfKQrXwUR0c0nmJvz7a0WQ/BzSPlTA07td53FEqYLKwJfCFtl75vBhMrUru04otK7qp
 impa5aZnlkJpUC1EhiVwejYNyK7IAhRY=
X-Gm-Gg: AZFdTZcdicaaPxzVtqQR9RmoETZSw2G90fdZY0iy/HaFXQbPYHi6AX6a+ABoeIshzOM
 P8qDxkIcZ5cSZA6wro7MO+0MNg8xPhuGIOpqo/P0ToPN/K7sUchiO8VhosbD8g96luTbcB+zeVi
 A7DeEGsrutHLN94HS8UcTQam5aVqSGpPhZXBppJElsUfu759XZJTZj972ZtAGncWOhc/3f4qAv3
 852XB6EtNKVVE5RtRU/EDlz5AZ38EJXfC4H13iaDDPLNpOPHalYdU1h3pJ1WbCoa/Ww34qe/Xwv
 ZAM9d41Mcn1CnuJcerIfUyqsAd2wvjhjkvsdesMi+9jzCWTI993AeEckcRK79bHXaOi0yOoDK0w
 +SfeTVURNDwkoLFSTfC2vGzub8OKfFdKM8V//IvhH2UCM2Rx3Zndbf6VV/FzTZkwmCej8mIAVmX
 xlSxApc96YCQ00CRxireBVqQ==
X-Received: by 2002:a17:906:7c06:b0:c50:6505:624 with SMTP id
 a640c23a62f3a-c513ac9aeb5mr2306902766b.43.1796210488293; Wed, 02 Dec 2026
 03:21:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Magnus Lindholm <linmag7@gmail.com>
Date: Wed, 2 Dec 2026 12:21:17 +0100
X-Gm-Features: Aa3M54o1wOoDRomjJSwSYNUJTfZp98XsZvZxfgre4VcvlGlUlN-6auSe9vqFS0w
Message-ID: <CA+=Fv5SOATeqdsfPoOSYBKByRNMoNFbTURSsMaKUTv_tHRhvbg@mail.gmail.com>
Subject: Restoring SPARC32 support in U-Boot
To: trini@konsulko.com
Cc: u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:51 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

I came across your 2017 patch removing SPARC support after the port lost
its maintainer. I've been working on SPARC32 Linux and have a
GR-LEON4-ITX here for testing. Would you be open to bringing SPARC32
back to U-Boot, starting with LEON? I'd be happy to help maintain the
port and test changes on the board.

I've put together a four-patch RFC against v2026.10. It gets a serial
prompt in RAM with a polled GRLIB UART and timer. I've tested it in QEMU
on leon3_generic so reviewers can try it without the hardware.

I also have a later prototype running on the ITX board. The factory
U-Boot loads it into RAM, then the new U-Boot reads a Linux kernel from
ext4 on a PCI SCSI disk. Gentoo reached userspace on that disk with both
CPUs online. The Linux handoff still uses the factory PROM services.

Would a RAM target that reaches a serial prompt on LEON, with a QEMU
test that anyone can run, be a useful starting point for upstream?

Regards
Magnus
