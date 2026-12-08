Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0725B606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t0db/cv1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxq2CNE0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57EA460AC0;
	Tue,  8 Dec 2026 22:19:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vMtxDSFZFqTk; Tue,  8 Dec 2026 22:19:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 43E2960A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768344;
	b=LTj3OSh5uqH9FfMtTMdTrq6/Z8WIzVaq+ipeWjWMKFCW22YInv3QUAPp6o9gtdDFVw2B
	 07/ZGQCeeqPP+e+hGL89oX7yMjFHk/Gb9yzmmu9si7qdH2PXJYW/aRfv1QTuWwp97wMi+
	 B5Wfor9SSZY0eeVV9spx3dGdDqTmJsjhalBWUCGckU6sYmnf7tQUhCmz78wjWfxQPgec5
	 q1DXl2MDtfc8HGGnk2AVe6X4bS93/UlHA/NOZtLzcKRGhZYkoswOvC4vKccj0ueHW8wYA
	 GEcgzO+huDvPol4BUznjb3Vsh3fpM3RKuHXd9dF4K+gRP5Jq8SAL20LCqe8lALOFhAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=o22nZvAZwT1tt28pGN+JZQ/FCTOogy9VLMcMgcvb6uc=;
	b=MgsMBMJi9F7+DN9+h43QgreRh8akDQG7fwdXMBBlNlrKfooKG0YjpMNSgLLiEkXtpbCm
	 AxRJMQv2AtfE7B52Hh9DveNDD/uJXqiEzvfYdf5FUtnYIR4J7Y8iK9I0iYQfbxg5LPD9d
	 fUc7PCO4TE2UqLfjyzxLDOUoWZems7mBU8sLyMy5ZxTwp+Ug5CUNy9uvtPFISpKR7ms9F
	 YYraSuUBIP97kIf8d/W5zdXCwlBCY7wO1QfJjXsH+ShqT9HRzRsJwp33Xf7PT05yWhuK4
	 GWxLYRihyY9b23a+bKZzK51pAnAtadoX6xEkb3Sv3t8jEIY16TdpSboqGY1gqT3l/Hg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796768344;
	bh=o22nZvAZwT1tt28pGN+JZQ/FCTOogy9VLMcMgcvb6uc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t0db/cv1+BWovd4lTzKRnPwp9g/3VZoOaYtYy3BRdiBWygzFgLUsk1RE1WZgPC+bS
	 cQMEtm4QUyRu0+gZ8+7pkA53Fq9HPaZtpw5PNBRIFR13Ep3VI2GUR52J9vGFKrHBgB
	 O+p4TGcTDGZrLbqSJosFhj8993bs4idpSxp3ufntwwkLdaT6PLrIyAfH+sC0keebBL
	 KBDCeHkNe9Ayam2RKh1KOT1tRIR2dOSUPEFJMmQ0GvcbyRFgHlzwyBDqumV2CX0JcB
	 w20t5ecot91x/IGS09OhWimYkLr2qHWQRVePjrevKV4qjNbPM1tDGB/YQrKConqAXO
	 skftXsn4GDh0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 43E2960A8D;
	Tue,  8 Dec 2026 22:19:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 082E125C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:19:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EDEAA400F2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:19:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 48YTW3RsIzif for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:19:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1EA7B4005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com;
 envelope-from=jpaulo.silvagoncalves@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nxq2CNE0
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1EA7B4005E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:19:00 +0000 (UTC)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38747f42472so269835eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 14:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796768340; x=1797373140;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=o22nZvAZwT1tt28pGN+JZQ/FCTOogy9VLMcMgcvb6uc=;
 b=nxq2CNE07qHBI2JWV+kwzhXrRsVSxI95GX9vc2GKi5WIAjiB9KKZollnzI1cYKOuVB
 FhsbbdAOffGSC/0lG/YaNp64rYaQrxb48C9LCoY2MoPkjHh8R+Q1CajryMylVdnjrpGj
 D0ppzbYGYDf5+/L4c1n9jmyjZAPL0UkOxWLNKEXdkY2BXkWQzAiYRYGQ7mFYZLEF1FAK
 pZ6oiNozGOHEu58Ms1jLePWr4at0MKLvRDw92SCClEDtrMCvWjIMI/zKBq5LWLqEsR+1
 LluPbXdvzuGmdZQjS17AJN0xQVYEREq7SSPCw3lRFyzWyRhRehkS52sLRbC/msYqUcHS
 nRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796768340; x=1797373140;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=o22nZvAZwT1tt28pGN+JZQ/FCTOogy9VLMcMgcvb6uc=;
 b=Lrw1wUeiIZQasvFXk5KebqfHrauJoA3WuSZ9v7pREwp+GbJWD9vlyPWCKF/L0IMPAA
 l4zez3egyBvengJjbf4zfP3AGUnyn3NRUo/eGDeHb6I3gY319TEM/BBSYPdwPV5STuQo
 c2+y4sdhiy7oS46RlWsiDnZ8fbJjVQK5L6uDk1UG/FV0+UViFlviBan3aZ7Zm+uPzXz9
 7s/vd2pL8wVH9n9shJLJITFq1Nwpc20E7otVRLbFzP5dOEurDEQzzsHUp3JAccODJmXq
 zhoeXvp1DHgkGlVbFD0NNLl2Lyj/AfztGfaZ+F4jeuy2fSDuSCn98U4D07t3mVbUKID0
 7aqA==
X-Gm-Message-State: AB4q+uGoDJ4avRmHsvrC9XAJDrOprHnNnSwqYz3k4+TsQzAqCEmSs9rL
 gR9ZoutJ/c4n1KHnFrwRerPD85MmTFAwGU+fqx4G9yueBZDzuueoogV3
X-Gm-Gg: AZFdTZfZcMBAO9fze+4kNh/PyCOWNVmHf4Tcp+h91Pb6RtS36OAklQYf/cJorBuyXJX
 CmLB2ik0qJrhsL/knnQwp2ZxSXu+UT/ZoVmcFHURbrWaWcHWkRGPmysSCeNzhecVrz8fZmkFqMU
 NtY2smroPTxpzBOmm+Fzvd1T0KJQf+UvvuWlp4oJGm6SDnd6zbAXG9cGqjrMZFFZaMWoxnlQbOx
 XtdiJ/jaAWcUiM7i9WyqJkZKNb8y37mvfqUvC2CEEGoQuUhy3+Dd6s9B6euiokJeXHdIwzWdhpD
 sXjzNDlqhRz7zgXbHaTpwHLIiE9uDpeKOfC29rkFT9igVMb7WoPr6WXViF6wHrlcOKeuq8suUSQ
 RgM6Otec/3t23CtJUXKWm2VI5k8ytVj6gD2GPHnCeMA1B7n2Ai99UevyyNbEsyKsiyLezjyFRCk
 85w5BxMwHxr3cOGOOByLp673/g1szc1Ll40aNgOwtEEycQd7j0mS+L1o73kH0TOlM+jXAPl3XBd
 S67eah4+LNG/V4/bQA0/zP6lkaR8kUTvWaAy+VMm5yyGAox0xYt7j4zPSJBOy6hzObZCZbnI/cp
 Q+I2Ap+/eyhBwk15/UEgYc5vb+eseqpOvSJifF+besc=
X-Received: by 2002:a05:7301:7d03:b0:389:b54f:f1d6 with SMTP id
 5a478bee46e88-389bc3c2ea3mr761897eec.39.1796768339692; 
 Tue, 08 Dec 2026 14:18:59 -0800 (PST)
Received: from jpg-duosnb ([2804:14c:490:135b:b225:aaff:fe93:9186])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befa229dsm968737eec.17.2026.12.08.14.18.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:18:59 -0800 (PST)
Date: Tue, 8 Dec 2026 19:18:53 -0300
From: =?utf-8?Q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?=
 <jpaulo.silvagoncalves@gmail.com>
To: E Shattow <e@freeshell.de>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, Sumit Garg <sumit.garg@kernel.org>, 
 Gui-Dong Han <hanguidong02@gmail.com>, Joshua Milas <josh.milas@gmail.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Hiago De Franco <hfranco@baylibre.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, Michal Simek <michal.simek@amd.com>,
 Yixun Lan <dlan@kernel.org>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: Re: [PATCH v3 3/3] board: sophgo: Add Milk-V Duo S documentation
Message-ID: <axh7ESvh6lbelS1S@jpg-duosnb>
References: <20261125-upstream-v1-milk-duo-s-v3-0-9ed94b63cbbe@gmail.com>
 <20261125-upstream-v1-milk-duo-s-v3-3-9ed94b63cbbe@gmail.com>
 <243508ce-c342-489f-99b6-11996824e20a@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <243508ce-c342-489f-99b6-11996824e20a@freeshell.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi E Shattow,

Sorry for the late reply (I was on vacation :)).

> > +2. Use mainline OpenSBI v1.5+ (v1.5 is the first release supporting the SG2000
> > +   [2]). Use FW_FDT_PATH to point to the sg2000-milkv-duo-s.dtb device tree
> > +   file while compiling fw_dynamic. Example:
> > +
> > +.. code-block:: console
> > +
> > +   cd <OpenSBI-dir>
> > +   make PLATFORM=generic FW_FDT_PATH=<U-Boot-dir>/dts/upstream/src/riscv/sophgo/sg2000-milkv-duo-s.dtb
> > +
> 
> I think FW_FDT_PATH is not usually specified for fully-relocatable
> generic platform build of opensbi to use in U-Boot. The text "Use
> FW_FDT_PATH to point to the sg2000-milkv-duo-s.dtb device tree file
> while compiling fw_dynamic" explains what it does, but not why this is
> needed?
>

Right, it is usually not needed. The boot stage before OpenSBI can pass
the devicetree to it in a1, but the vendor FSBL does not do it. The
OpenSBI generic platform needs the DT to probe the harts, timer/IPI,
PLIC and console, so FW_FDT_PATH is used to embed it in fw_dynamic.bin.

> > +This will generate build/platform/generic/firmware/fw_dynamic.bin.
> > +
> 
> Yes, if I understand correctly then U-Boot main app is build with some
> dtb which is passed on to OpenSBI M-Mode which provides a lever for
> S-Mode and run U-Boot Main app;  is that not how it works for this SoC here?
> 
Almost. OpenSBI runs before U-Boot proper, so the DT can only come
from the stage before it (here the FSBL) or be built into OpenSBI.The
chain here is:

  BootROM -> FSBL (M-mode) -> OpenSBI fw_dynamic (M-mode)
          -> U-Boot proper (S-mode)

Any DT describing the board would work for OpenSBI. I used the upstream
sg2000-milkv-duo-s.dtb from U-Boot because it is the same one U-Boot and
Linux use. OpenSBI then passes its fixed-up copy to U-Boot in a1.

See also the OpenSBI docs [1][2].

If you think it is worth it, I can add a sentence explaining why
FW_FDT_PATH is needed in a v3, e.g.:

  "The FSBL does not pass a devicetree to OpenSBI, so the board
  devicetree has to be embedded in fw_dynamic.bin with FW_FDT_PATH."

> Looks good, I'm not sure about passing one specific dtb to OpenSBI build
> because I am not familiar with why this is needed. If you want to add
> more contextual information about what is S-Mode or M-mode and the order
> of the software chain (which thing is loading some other target, and
> again, and again) I don't think most users will care but it might be
> clearer to do so for technical users.

The dtb is explained above. The "Boot flow" section already shows the
boot order and the mode of each stage. M-mode/S-mode is generic RISC-V,
so I would leave it out of the board doc.

[1] https://github.com/riscv-software-src/opensbi/blob/master/docs/firmware/fw.md
[2] https://github.com/riscv-software-src/opensbi/blob/master/docs/platform/generic.md

Best Regards,
João Paulo
