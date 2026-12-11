Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12634606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GoQUCNyB;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=G0rB0pOm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBB4960612;
	Fri, 11 Dec 2026 03:53:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cbF8fgWCLYWI; Fri, 11 Dec 2026 03:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3713760621
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796961201;
	b=V+j2SEQn5AmZXBMcc7OwRmSUUmX29d86kjfkYZGP8uKM1A/UagoncDyZPwYV57S0hHX5
	 kxoS2NhYwKa54Yv0q/bqyuzuOnkCDPwAsnD16fvrh3FVDUPwGdY8zXZVSF8nXWJEsNrEn
	 M64udzh+m7ZklH9Hw2LjQj2j8ZogRuaZPW5TfymoOWqLpFa/UZLqEeBliv2COipjsQBDR
	 MOcz4R5J2E+K3TgFqYrJbzl6pxIlEwzEzZPXopXGaCzsyZQvy6092I6ItE6KkwHoqnKxH
	 hVQrJQZ+vNbjSNo5gdxVhRD+TGBkNGr6GnwcXW+I2/DyTTVRFI0OrozNNoAH/oT6izA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v7+YciBRiw4n4Rwi1RDWM1U8nuDoPtis5rjOthEdhZg=;
	b=OGVsBrwAT06ilazR5okoqD0O7oq5opMbsnoAqC9pDj7yfjEoj1f+NRAt2ZSPQYmO/6jz
	 S8LJ/Wkq4DBclsus8zvsP5mPFlr2dNnAZa05JeNpQziSgX5VCKmQeTi09bHmfz0a6nmR0
	 BG2jnj69J9wefE82GpZHjwzI6yNU+z5mS/du8Bf6fofN3uxjllt5eEpKb5IMvniSys/pb
	 E8+UogkfJrCyeXGSQoQ0kquykiZaPW1VZQPRrxEsghtxRl+I4U3EK4WaUrZDv1oY9V/H8
	 ul4WWXr/sV6rExwWDCVeNpyeGnkvP53x0xGJUIHfnQ9ymIQBoxsvTuCI/YG29+H4H8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=G0rB0pOm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796961201;
	bh=v7+YciBRiw4n4Rwi1RDWM1U8nuDoPtis5rjOthEdhZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GoQUCNyBNYtx1R5GXUYrdJQy++qjH1oZfYiN1edSZQnnwNsCQSiPf/SSYdKdK/+IM
	 Nh1y6LVZNV9yXiGybog3EojLbC7gDcrqQ7ghu+o3Si/Hth0vqJ8reYoOIiNbcBniIG
	 ITYbo6Nsp6rOdfK4VLSKikDheWhzPMGGee5Yl/8wsZtShDnf63YPFYqkQSmxv1JfkY
	 Jg7+ByNHPDyfJx8YTDJyZPdvFNlVexjEsba7+0sI7meZGBWyT9acM+zMrE6NnP484n
	 Qp5x17fHEdDUbV6HyvHnT9xc9/OmrP9JMa3H21GYCIiYeSehPJnt5IXjEM1ZJmswcX
	 F0/xS5iijDKfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3713760621;
	Fri, 11 Dec 2026 03:53:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D174372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0375660612
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id llucHak2DWCw for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5222360621
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122d; helo=mail-dl1-x122d.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com
 header.a=rsa-sha256 header.s=google header.b=G0rB0pOm
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com
 [IPv6:2607:f8b0:4864:20::122d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5222360621
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:14 +0000 (UTC)
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso533968c88.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796961194; x=1797565994;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v7+YciBRiw4n4Rwi1RDWM1U8nuDoPtis5rjOthEdhZg=;
 b=G0rB0pOmeum4K5LHps/Gp++KGSqkwF1NAzEqw7oI/M2IEThi+m+vthgoEVP7R9UVBv
 TMPujt2F9jvMlKXtTX3FU0IDMjilv2nmpRwCpaUTocoaktCzTRPNWSZfRZzXpF3Pz7LQ
 Kp8MN5+r1EPX1bqJR4syOVNhRudzDOqmncujHffQVQx5dm3RODl7axZCbiMecPYRRHbj
 bXWfi53QJG5Fj1vgoQkAR3KVAcbB1aEFF4qhBBmjACI/jKimg2kD3jJvDnwo5i1FRDOq
 mSwz0M8VUzeE+cCUAI34hz9xvtMvxNvyOkqY1eU2CodwDKcVKFbICINqXAdIW01Lq+mA
 yDIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961194; x=1797565994;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v7+YciBRiw4n4Rwi1RDWM1U8nuDoPtis5rjOthEdhZg=;
 b=xeDXHNvqUILV60zooEe91YZS4ebkftnzdIz526qs5nxP6v1qTlElRCh28oHuuu+23K
 DUWZd9nfhZ+MmK7GA4w3YY5RZZNCXjOtseRdj02I4HOKTF9Eh8Jdk0p4Dp4ji8pTyE4e
 rsbzHgPWjRqTSSgOdqQEYiPBrjmJvlFFodJWhALJ73WhEefAivzA9JgBBfbnfSQuCUrs
 EFNlQtabuM2AgU/YK/AO5G+txJFSAt0ipzzDgGJrZ6Un3xQrjfrBgJysPrfvjDF0nmZt
 DXF+SoZ7v9YisT8MoEwH9/vtq3mro62anwO5etEZbHLmONfu4rzDf2/nlQOGLCE4emfN
 ta/g==
X-Gm-Message-State: APuU4Z+ht+v2prv+KF9UKUsvTKbYhIieOinOavP4d4YtO3O8BsJoDBqF
 3uLUtK21S/yzplIwO2CJtsVdytGewGwPnp3fkVftSxzblK8ljtkZtpKuVCFJlVJAsZ0l4AU368/
 yTVAnUPkWINhYgBdR4QiPqHeuXKZ04XOwMeHqil8Ua58AwXmzP2t5jVRiSJs6l7M+MiBeNjMNcn
 01izjvH3kxd5V4q8UXCgXAd737J6LSPw+0CmP/vecEfPMaij+ejZ//Ra5p
X-Gm-Gg: AZFdTZf7M3DSKKR+NdZYtlY06K1Jrq++i7PBJzW5RZUMICQoRsqaEneE+7+KZWlWqMF
 2yIFAwFJdMVX4tjyq7yqnS1TYOSZeGFfYsjwMoNkiKxxMPwzuieDsEcMqK7H7Sj1WESUqz2N8GB
 coU65PYq24oQB5lMfZjeTaOys/gjF42UBoG0yJgqpiHGiQew0FDNTO0wbdr5KjJXjGpR2zvaGz6
 bfJa/rsGkpwhYm1YCoyqCdicAlfYvAgbWKug9rci2FMdAW4IlLQmqFVWyuM3KRZwUnwsgStPxSQ
 bJs1HYjFN6C3vrpNF40XRCGhDrfJBjvQ3/jELabu6xOJZjmCh5KDzx6O9p6xFZP3KqG/d5lhTzF
 ynIidx+Y4hGtgmnculuKG2e5tCvV5/4UOtvR64rS5J2Ot1/Dx3LzXlVYE2pNvId75k3OkBGSXzN
 gsC5fHa2LIMcACBs49TWSSnrABWr1AHYFITtaqI7weYuonn9Ngiii9ZBdgEFiXaw81W7xO+c6TI
 UoKAvpaQnT43tCu6CFOZPYDRUojHqHPEAnlt2su2uP91fQswJKdgRi2OOIog0ZqzynTojl+KOt3
 dSY84ylq41nSdhmOD0Ot3i/PfZyvVwz1X82u9y5UbXEV
X-Received: by 2002:a05:701a:ccd7:20b0:1b5:d170:5ac2 with SMTP id
 a92af1059eb24-1b614da1324mr1428630c88.15.1796961193788; 
 Thu, 10 Dec 2026 19:53:13 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c54848sm1135605c88.15.2026.12.10.19.53.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:53:13 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Charles Perry <charles.perry@microchip.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Rahul Pathak <rahul@summations.net>, Anup Patel <anup@brainfault.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Romain Caritey <romain.caritey@microchip.com>,
 Mame Maria Mbaye <MameMaria.Mbaye@microchip.com>,
 Tom Rini <trini@konsulko.com>, Rick Chen <rick@andestech.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 Michal Simek <michal.simek@amd.com>, Conor Dooley <conor@kernel.org>,
 Peng Fan <peng.fan@oss.nxp.com>,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/8] Add support for RPMI to U-Boot
Date: Thu, 10 Dec 2026 19:52:52 -0800
Message-ID: <179696098143.1299324.12378012043647563439.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261113-rpmi_v4-v5-0-6787318ad186@microchip.com>
References: <20261113-rpmi_v4-v5-0-6787318ad186@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 13 Nov 2026 14:42:54 -0500, Charles Perry wrote:
> This series adds support for RISC-V Platform Management Interface (RPMI) to
> U-Boot. RPMI is an OS-agnostic protocol for communication between an
> Application Processor (AP) and a Platform Microcontroller (PuC) [1]. There
> are some similarities between RPMI and SCMI.
> 
> This patchset first adds an abstraction layer for the transport
> (UCLASS_RPMI), then adds two transport layer (SBI MPXY and shared memory)
> and finally adds one client (or service group in RPMI jargon): the clock
> service group.
> 
> [...]

Applied to u-boot-riscv/riscv-features-for-next, thanks!

[1/8] firmware: add support for RPMI
      commit: 1006ab875bd66f188899d8bed2a7aa579c102c75
[2/8] firmware: rpmi: add support for the SBI MPXY transport
      commit: a2649e42f262868933b1bb57a23ce437a0fbf5d9
[3/8] firmware: rpmi: add support for shared memory transport
      commit: 353b3dbc515d29a78ffa4592df15e2d68b02262b
[4/8] drivers: clk: add support for RPMI clocks
      commit: 3588b471af088f8bf152c85eacc4c5c40118c4d6
[5/8] firmware: rpmi: add a test and a sandbox driver
      commit: 41bc7493a92d4e1b85ecb56a7c367a8fde1f734a
[6/8] drivers: firmware: rpmi: Add the mpxy command
      commit: 8a8b4149d67e3baf9929ac2ee39d8fcb005ed212
[7/8] configs: qemu-riscv[32|64]_smode_defconfig: add RPMI configs
      commit: 06856a2df3fc239c24456b52647131853d09d5dd
[8/8] configs: qemu-riscv[32|64]_defconfig: add RPMI configs
      commit: 3203dec559a7cac8bf0877097806d9b716c33805

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>
