Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85051606A331
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tzWpYZl5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlddBUvH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5EF360B00;
	Wed, 16 Dec 2026 16:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uAKNoH9WXEKn; Wed, 16 Dec 2026 16:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47BA660AC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797437168;
	b=FIxmCgNS2BKlBiT7QbjisUsPdws2DUdWynJTbtYi0+fOO727k+sTZoRajWjI1hoQmR9X
	 02EYTnp4znJwbmInSJeTVYNhYSaqER0C+XRupY+FAZ3+5TkPhhDjS/3Jf9FAC9aZAbz6E
	 OFI0nfU8iQV3HazY2PANqPzJkrFuocrQYEQRf3SB8MbD1jlth0QZ5nI12hhY5NMTfphbZ
	 hb/BUi2T4byHOTZiDH8tvXJPBFNaFVi0WcVmuBf+VyhbFzCyMEvThXxQjwhpCtIhL3fiP
	 87T5Nq/PmYroDvTAIjhMtbi2Vyo+rKiSAX/CDnrwpPLtoVDa63wdyTwHGAuQwgG/qUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797437168;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sDKHpsxqJArIclm3p67E55+hLgfzgysqJ6MAvDm3zGU=;
	b=IL3QUbQo/MAHS2tCdjBoX4deGmlEW8KIqOKugGh+2uLcQ84MNf9uMIf9ibE0d2j3+UKr
	 ypf0fMLL0KZoQFKdwx02VTXhWK4NFtOxsaoaavG/Jq0IVRQtmtlMgyZIiqpVpOxQZxqbZ
	 qZpR9xSTX23z15UOJEfAXCVZ9F4xDcrmvMw/UzmP64aw4tpv785FPhGqmgR9uquV8tP4A
	 Nj0kMFRBI4BZTdK4G0DI7n88SFZdtX7Pn0rn701z5XyYgg+Kzgh55epJLzCyo/edcMMXG
	 zczF0kvNDmwMU3Pf9q4qGkFxv6evybVgJfXa3lx0nKVKHgDNqcQZuhm4JOBvJy1iESA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlddBUvH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797437168;
	bh=sDKHpsxqJArIclm3p67E55+hLgfzgysqJ6MAvDm3zGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tzWpYZl5rYrhkLeI12OnbeT8uVjLjqavl61elpy9kP9iNzhAhc0fVHNVg3x1LV2/h
	 AMDoLcQd8cINR028//GbHhtjyMq87XU6vbJOUQAzlP/7yfWkj9Wv+qeUckBzJAXjXK
	 QDsPBpeKPLzJVWtTFNHsFHcDrOaytZyM5WQi9DOLr3M3W/dgVpaZzwkH2vI7wAmCsc
	 U5bW3BAxEoPkA09LuMRKF3t4bN8X8hiEGhZn/7ObxP/QXnvEvoTSJWNJVYOyhhZL7+
	 AcAboht1zEXP89kH0HDsu9LDqb8C/dV1LJxM0ukx6ap5A8qfjfqTba9XGZii3+FYm5
	 61J91ejUGX+rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47BA660AC8;
	Wed, 16 Dec 2026 16:06:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 76044372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:06:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 67D7B60A92
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ylMyupIHVQIW for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:06:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55F91608A8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NlddBUvH
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55F91608A8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:06:04 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c55e81a5ecbso396147866b.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797437163; x=1798041963;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sDKHpsxqJArIclm3p67E55+hLgfzgysqJ6MAvDm3zGU=;
 b=NlddBUvHrpCuV9Tdy5oxPy/Jc/cCwZ/uEEqpnX+evc4tQ+4eegs/tTEYexzuK4Butt
 5kSSuBE8aQMEs9nMEW1c7W2RMo/LCZLQPoAzoSy3s+otS9ohULkkUi4Ykw20DW5NSszD
 sKZkty3CdTGG6b4bZ9eIiDKWWONBKhLSB2eQ8S2IoG/fbUFI2fDTlBiwF4Qysm5napYY
 1594CaKmQ+BUpA5oMmD3tV2COV3rUPD7FebO/6rjcw+jbRk0YjXpzFnsh17YG5tNXqHc
 lMlYH1HBK4wZ5mLfdy7mT8r05Ryv56rFs8oVHBJEQ/XsI7L6pPTvEvhtPTBChNCjAXPb
 ekBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437163; x=1798041963;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sDKHpsxqJArIclm3p67E55+hLgfzgysqJ6MAvDm3zGU=;
 b=sHQsh6qddB+08k8oM5mhDY94KFpxTSCXDVVhJLttsh50UEEOPpicSMFGk1v6S0WMHB
 6fUGxsYc+brY5On4/531zPUBC5lWpsZ6IOS9D4LjyOytO0EXAoxqO0Xsb0VdKLu58eOb
 KCTM3YawGLWJRSot6VGR1EPwfZUSeuasjc9a8E0AdHviVs8yJ84J29sqf4aFBeBLHU6W
 LgBYT9DIxeFs7HN5STDWt7jptqZ5ovwodM3ky6BGJpXx2Sjr3R8B1uJ2fUIW5MS55IDU
 ERsoCSdOrLc339vXSXqdE6+h8e4mTbtZ8VMMfSuw+Qt77ggwNG4E3DBt/TIb4oglN4Yu
 /rhg==
X-Gm-Message-State: AB4q+uGFGuXwnSKwo1a4vCK3WoMsYDVMMoD00FV53BQ7NXMiq5hBMRTF
 7DjJ/oYfx3NZGwpsxfle6stJvKDhRuDbp83xqnpn07COtieWvFP5myWZ
X-Gm-Gg: AZFdTZezfYnCUsRIqHCYv68Sd0vjyTpCYHNf+A941tt72TDyUMVgrBkd6aQfSS2gx5C
 JJWZq7/lUwd8qICacwcIUQ+9Nelrmuovoh1+y+Gym8fv9gUx2np7eZhr3GWDXArYnnDsy98w6MT
 XhqgHeR82evYvLndHXMDFi48yonk369o0e5Yp6W1d0ugWo+W/ZEn9L1IJyPHaLFPafv0q6TYxfA
 pO1KE0HQDZU7UydfqkIOWZkDMIacTiBCYmLc2b7vC/W+FBgE/RujaqiQnwuWraHUt2OiPo3tEDt
 bR+5XP+YZ+y+FzpywkEsl6ubHJmuB4ofPtIE6UsHJgts6UJh7mSnFMBvgc7ZzU0fnwnEg7gYuOj
 /jZyFmV+XGepXMKtkfyUN7Kmju1LcfJgyxM3MhUQ+7j4MREEc9IqlHPuDQRbnxNNCM7oH8XGkKL
 oOxnypnXceMFmyqbAUR9FzyqGFRFKk3kCmkhDdFhyXuLunm2oihBpBxc/KgpHPQuq+J2SbSB3Uh
 cdhjJDYaQk8gvONsNFYoDpQtYoXZW7+2wqSLeCAVqDIiG7ngnqRh3IdSvvuxXKMucAjET3g3f9a
 Y9Jrnz3M2eytV/PK0u2myYyXoofQC25pedWNYoCLhFtTCVNRq5BK33FKxlpInSZ/YW2/FH8PhTb
 htmcrNNFn7GqA4szclbwpGxW2ND27VANTFbc7juebJ2PRCsW+EvI5cY4eKtMEacrXhLA+zEjORa
 sqYPj4LwFftSc=
X-Received: by 2002:a17:907:d7cb:b0:c55:4409:71b8 with SMTP id
 a640c23a62f3a-c5675160769mr226599266b.20.1797437162538; 
 Wed, 16 Dec 2026 08:06:02 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb639015a1sm1440892f8f.25.2026.12.16.08.06.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 08:06:02 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Heiko Schocher <hs@nabladev.com>
Cc: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>,
 Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: Re: [PATCH v4 00/13] powerpc: Enable LTO on mpc85xx
Date: Wed, 16 Dec 2026 18:05:59 +0200
Message-ID: <20261216160559.79791-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <4b562e9c-d296-7eac-fc38-1cdc8f401d97@nabladev.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <4b562e9c-d296-7eac-fc38-1cdc8f401d97@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Heiko,

On 16.12.26 10:29, Heiko Schocher wrote:
> Thanks for that series... may I ask if you have any numbers
> how the binary size changes because of this series?

Thanks for the reviews. The series enables LTO only for the two
Turris 1.x configs. With Debian's GCC 14.2, patch 9 alone shrinks
u-boot-nodtb.bin of the NOR build by 55376 bytes (7.4%). In the SD card
build, it shrinks u-boot.bin by 62088 bytes (5.9%) and the SPL by 14852
bytes (17.9%). The numbers in the cover letter are for the whole series,
which also adds BCH ECC and, on NOR, adds ubi and drops NVMe and SCSI.

The other PowerPC images change by -48 to +16 bytes of text.
Separately, with CONFIG_LTO=y forced on for the other 54 mpc85xx
defconfigs, text and data shrink by 4.7 to 8.1% in U-Boot proper, 10 to
23% in the SPL and about 20% in the TPL.

Josef
