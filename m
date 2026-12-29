Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491A4606A335
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oyvCfvGD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgxlR5z2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C504607FE;
	Tue, 29 Dec 2026 17:33:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6QzG2nOamvoq; Tue, 29 Dec 2026 17:33:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7714760808
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565626;
	b=n3tJXE44q74nKQKFsMkVhp4pNHWm01BP1r0AAbdiQwMXSMrzrMts5v25PWi/o61tafT9
	 UKCfMshBYHaeOwYO9ETMnYnCcgg+fvw4IisIFQi3ojltOzkxdBoTRvRHo0yvdIkxi4Csh
	 0MKzS2WROtCogbYl8DrWOWupRkq1DtdMQrh8oJPRgmMVIOU6yf+m0obZwvTRorqEmH5rV
	 dXokgbxhO/cM+aiDLYCT8Q1GvsvtKDXgJlEGn/AFYdlS3aFA7qMtvfAsAj8nu7c0ej2xZ
	 4WV+iwYpeh+ZgsM68yNlQMfRdEEI0OdXgGf1NndEypzyvnWEcAMhYhggr+gFTDkeUmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8uoGk/cAql4pql8uiUTI9iMnR35GkBx5xDpQyxzY0dk=;
	b=mdD3Iy1NwW4Yr4w+dkPMTOic/7DSYt2wq1ogyCEKTc8grBYDosXh62BHoC23+4yah9M7
	 uNzjcDL4SImbWyuRF7YTjMd2ddKpFuq7FylBgHNWr98fc7Yyqy/HfX+0b0G9XSVqCLSw8
	 jIBpeJzus1qJYNTbbj3L7MdHZWvQ/qmqD9qPkdobabFhnm2plNRy0w9humUJpOVSp9GnT
	 hKw4l0KON0yYFoujmXlKI/zQGlCtTCx9nGWShMtGIi/OKlYPqLkPZtNYmSjJpv/Jm1+yk
	 OQBMhwBWRxqXwPir76/3wxjWDYoj6yE0vnKezsdjJTQcPqvtKLSj2VwIg0ZvhJxXU5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565626;
	bh=8uoGk/cAql4pql8uiUTI9iMnR35GkBx5xDpQyxzY0dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oyvCfvGDl3Qh7JODavsFqKCER26fUedycditLAk5zosCKWl0DRqo3yUxSp6yaKN6H
	 djNIdmJyykrTEGyv+Cvthzdf9dPSPmy2nn6Dvsx/HwLoj8OmzF2iGc6sGZNL1b0a64
	 BjFOoB+B3eCIa5ZOSiLHGIIeJaY0EYQKvRTnOMXcPex7p1F9Ni0L5XgnG0mD3Y/VMI
	 nbisVyuWLI43aeFlULJ+Mr9mL+ioG3wedHJoK+cdRF9M1kXIwMwSLt3pONkEOJd2id
	 uIXakfLhV03fu5clZyrM9Zkv/HWrHmGfT8W4rNWox96+gBFpud0vdaO16QRtO74Dgc
	 gtyAFbrCem0Mg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7714760808;
	Tue, 29 Dec 2026 17:33:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E82E12A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:26:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CE85880E12
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Zyx6N442aZB for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:26:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EEA9580E0D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZgxlR5z2
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EEA9580E0D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:26:31 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so1200775166b.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565189; x=1799169989;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8uoGk/cAql4pql8uiUTI9iMnR35GkBx5xDpQyxzY0dk=;
 b=ZgxlR5z2e4Veka49aVYTMw1dONHvuvPJ0Ffnkju4IdKrUwrj6udqI9mf9Vquwt2TdW
 q5dDp6sLskI9Dj8p8jJzRu/WZIAuowDfBkTXQAJtPjrnnAbPM1CHGn4UcPDAh/CGlIPZ
 XSNqc4gjmRuTDOUv1el/g3AfHZTiWHy2EER5jSSIQf/lBxTdgIQuEtDMI0IJppDaJfEO
 xAIIFgRjoh8wxFsUdYr3RYW2N+YJoCqohz1/prKZM42Y7WUXpI3dqt8CeQvlEHic9wwp
 IonCHZSuF6HRIPLcnyinRZuhVflxzMt/cnlW9lAKGn5fEtqOi/1FeCzJsu36rnp9dmDS
 m/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565189; x=1799169989;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8uoGk/cAql4pql8uiUTI9iMnR35GkBx5xDpQyxzY0dk=;
 b=RY9haIpZ4+NPUam8ockrsQHJ1NYb24ThF1cdI2EByho2i7elB5v81mGEXdE7XW2Lt7
 kqtORG1SJ8RSoCh1q51aoqjjMZAkHRYE3zwThceu3Tqa9vTjghJRBMCyr6iWjljDmTu4
 cgOvKBGAsnXjVRviWHWN3fKv1vVACV78C05Ah14cUHM8+w+EzqUTXKebTUng4R1iQQW4
 YKdkHwRXX4QbV+OC3s+j9mfpc7Cy+sxZ5xMN/dPTA/LDNQgI5hIKpQBAj8rTTP8mV2ow
 i2VTewwEM6Yw4kYLNEwzNlB6fgRV+CFAhxsu2t5WlwwpRr4oL3wGJYZnZgwbwAUxqEa/
 c/uw==
X-Gm-Message-State: AB4q+uG77TtSN/377Lqqw9BurTFgCDZDWQgfi6pEniljbVPk/gGfE+bA
 UE1DIFIfeoTrnRzbh4rb3MV2bqwsN11fu8TgfSjAigbSwARH+NpkIY+f
X-Gm-Gg: AZFdTZeqlzK/Yu3A75n+9AwoRtgwduMRnwSyPkXeR1ZqMwrFWLl+5PhWiV1PsLh19hm
 qBw+Bp8A8za+PZ/rPAJE5NiFbmIfGb2yQtjReV13ftPbysllBpnKbx6q+40IXJdoMLU6363/jKM
 QZKUcf4zRvRYUAtytk+5Xi2qTJFCWerRJTJcTSiI0AwaxOTpor9wp3oiIBAbqhOonETNTWY/1Xp
 WicDU9VZDQqCOtRP9RDVcqngXUC5pcDSvfBcjUWNQ35yGkQd8EiKLtTBikcxUIgAcBIQy24vHGd
 MDyMLYOG8ho1jP5J+Qw+017rvIlhw5oC1cTybHi1Y4QfGFk/zS4hdZyjdtIL+A0Yr/6ohg9rEyZ
 PBemy+o6PjlbjEJoUGlsYQQ4PqmbPgtTpYaV6mLXirx7FASnDEIIlh4qrWltjdoUYmoi1ELDULc
 LZWm9YsdxABA5LpKY9axWsMscbMiKTG/M+Pk37V2iK1YA8PWnLy8ljdicy6YDTTGtZmLr63X4d1
 UH4sjJPzcPcEagLFUE/sRpwSNbRAcs5dz87Rq8DTlFHhbKq6Dvdi8oNdllyXDtoSOZ8JCk3I2r2
 v+XLrsO/vpZGcTBAzXaXLTJvm2ShYKZOw7oFl960NhvWDHZcaVOx6BNp6vIzJ1v2fDv2pfbkjEF
 JRsrex5E=
X-Received: by 2002:a17:907:c10:b0:c55:5428:e6f3 with SMTP id
 a640c23a62f3a-c59e141d7e5mr1416408666b.31.1798565189334; 
 Tue, 29 Dec 2026 09:26:29 -0800 (PST)
Received: from aragorn.endor ([195.136.82.49])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5c9b54sm873456266b.23.2026.12.29.09.26.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:26:29 -0800 (PST)
From: =?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH 1/2] clk: rockchip: rk3128: wait for the PLL lock bit to
 be set
Date: Tue, 29 Dec 2026 18:26:11 +0100
Message-ID: <20261229172625.265473-1-krzysiek.sokolowski@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4JTFKJDpHZxM5XEvqzQ@mail.gmail.com>
References: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
 <20261221-rk3128-clk-v1-1-78efd49b3acf@gmail.com>
 <CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4JTFKJDpHZxM5XEvqzQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 17:33:45 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

> Would you like to provide patches for the other drivers as well?

Yes, they will be in v2, one patch per driver. I have no hardware with
these SoCs either, so they are compile-tested only.

v2 will also have the split and both changes you suggested for 2/2.

Thanks for the review.

Krzysztof
