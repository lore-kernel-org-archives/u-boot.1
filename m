Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E623606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yNcxhS41;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=i5dxGSZE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06D4883C00;
	Fri,  4 Dec 2026 22:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73NkvsfEW2ZK; Fri,  4 Dec 2026 22:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4CAC983C04
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422754;
	b=R34GsNLAdncHqqbP/xu7hxE5NAqkjV64SOQuNfiHbhSRs1kduDhuTzHw2pmhSDbhPCil
	 8Wo/zqw36olkmJawhWccWpmD1/3HWS5w/AuTWMhZuwO3HS2qCfrGxqMJvqxIVCxyaY/f4
	 VTxK381ZaQ+VychuEe/impwphdztz36aV9qyu82YOWoNLN+xGCdRKM9I47YOHMkoExkvE
	 Uv1U0WsPqtvUeaNOdtwkOd1onTmkUYD3chF+kBRRQpPYOYlTsKJn+00EiYCw/5nhqjX5j
	 jxIDRvMHf6XezlBZQkwxio49oZ41Gi4N71tMdb6qYdpDniNRQwBu9ZI2dzvj3FZKs5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422754;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=eSCOTi5B0iFqy4tmAcyjXs8VU4Q7nJAkYGHzPNfSK8I=;
	b=pjS1kd22q5YW57AfROxngCO4+JgjzmF1+VCJSKazOjoV03fntVw4colOGb7T+ksrNTDo
	 h1zi47lOrIg8OsEbt6XPd+X5vPGnt586B1RbR1cb7pIe7G1Q1+NpcjHGr4lSHjDhzoZYL
	 oKtyvu+tKHZtvAykjrvtqtek7sLnSgeu355TC6hKU4u3rd2vQno6rxbL+wAirWZi5luJg
	 zlNO8IMX45OGONlZKErp90ndeUO7kGr5gKc1iXs4ZAGidIpiGLohA+NBR1y5rjvOo+HBw
	 jFcXtkLk7tpMbmRQeDmkzmQEmQkVfbJbIlg63QoSc4XUwJgRSvGx/pEnZcwybuLrsAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=i5dxGSZE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422754;
	bh=eSCOTi5B0iFqy4tmAcyjXs8VU4Q7nJAkYGHzPNfSK8I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yNcxhS41hEQBTkY3/4rYRFdQWz1WrpSzK8XoXtsd1D4nbZ4y9cBIMcADFTC+dSFbL
	 LRIX7IKh/yz4NZbSKZ3nLdi42vI2JpR/bCrqksPEysluO4XsR2FYnU+b7xWZ+Mmyqt
	 x2Pzc6ykLlQ0Dfwf+t1zJ66Vzankap+9gGrLV55xBYf83SwEJkEvi5J9w5eh8zJ+Hv
	 Ghmd6mgK7cYqZRsM2I1QZRrGN8YC5+xMnLLIr1AdivlTkLSmzVtvvMo0UmO1jg+Xub
	 DrgxBFT2tcO3IKMXYZx33yESF4hASMEMpEuwvCle+QTXrAKJWGnm+LvpMV7k7+4BpQ
	 lzog0VJ1L94Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4CAC983C04;
	Fri,  4 Dec 2026 22:19:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63F2E9BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4A0AD83BFD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pbILukEpLRPC for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CE5183BFF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=i5dxGSZE
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8CE5183BFF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:10 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-863fb92df84so512559a34.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422750; x=1797027550;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eSCOTi5B0iFqy4tmAcyjXs8VU4Q7nJAkYGHzPNfSK8I=;
 b=i5dxGSZEefF5fQ58mZqCO42EYqzcPcgBuymN/fwylM9c1WUAwyFECl0ZAH8oeAOtzU
 1Ck2Av6IfISW21m56D0h1Cs0zwYsfrOjoj9N52W6lKn2vUUDZVyoBl5AHQnGza6g0JYG
 k1mJhPzSuU+j+ChRM/hAU+JXbQHEe6z03+jA8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422750; x=1797027550;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eSCOTi5B0iFqy4tmAcyjXs8VU4Q7nJAkYGHzPNfSK8I=;
 b=HnTSOHPddzArtgrtk1QgE25+VsoJMZu+phKnKEL9rjMjJIoVZDujwHlR3fyDixrINv
 YnUSapQOzPC4DbyitULtBDZEc66gVV801VvMEI/7QwJcPhPwnyMRPVffgx7owlB3m3D4
 3wjBvM5io4UIga+QGiJmfdOLiPHsGIr96YqR1xHygxCyTfMKmJ/6QJK+xS6Q0OiP89Nx
 ZL+GVcWg8DynOM0yti4g0MIW4msNF2EHyWaJJl6N400MGSnsdANhCeXR61HZA7/S3/9r
 aNC3SIburqdVJ+GCnAjoUgdJb7q6AupoFyWyx+9OcnTB5LwKb1+WHOf2pFaJnRFDgBtB
 ZG/g==
X-Gm-Message-State: APuU4Z+ccnENcAD9zCdfgWhxEHvEpVBx0sr3PLGbSsKQMbhDMrCUOl6L
 RQh4PkQ0uw35DOXzH/JqbGKHiasUvb4+/Sx37mjtjnGe8+sCUnU+pJo9E2TFHzNCTYE=
X-Gm-Gg: AZFdTZdhQzKcGYmS/J1Jc7d7mdbK1SX40nhcZ6xJTDYqw05q/8wtRQf6eVb39FFCctA
 k+adeO8JXSAm7QI5qkFNCrPdipchjtmrDexLV8pUpCsHrOiulEe9p42swMrN+UiLZMuPE2PHS/s
 gdlX2ro/Bo8J4bSOcZvmrfK5EvZFTP67AvIoZ+iC0SUFa9K3iQRzt680j82i/Vmg0ehPNIEMmqx
 b1xsOU804Q1AilpL9HEsc8tUJLv+T2FbP7hZLIqruouremGoADMr+WuVaDRK6BDmMQ/qs2FrPak
 /zqM5M3YNWqApAzotiR/p3AMARLoeLxaVhkz1BJ5gYX/yoH1Bf64jwimAPdGT899tITDSFFiFHZ
 Wqaivee6LLfVWiDbf88Ahk7rZkzCA8EQ4iVNdsKBe7zumRXLS7rauMP3qMfyxxZuIS5R+m60TXo
 Whz5JqVDqhn8Jnki/nR3VJ//pnillabOY3Lsi2BkjVHmikMW90/WvuOLWJzxSud6PQdTmyKu3b/
 2nSa6qfFyKq5ncMC0/8X/JGc/NEAXxbPZS5FFjFFBa/gyWxJSFOUW7KiFGwT75T4xJcAp50nklh
 IbbWKdZEMEn73Z2muC9PBTTtAR3MCViMArcEU0RhjHKSXHAppJMXmjQr8wHN6/1e7QK/vboeRac
 7cuKZuk0/uETBBBE/+44pZj2yNmbdBLrc8+a5iksxBYR5tx9i86xx1ENyOTNiZ397HeFCyyIHwU
 XtrlFtyEd2AYRo+75rBlpIzMqqES6hGw==
X-Received: by 2002:a05:6808:244e:b0:573:d802:faf with SMTP id
 5614622812f47-57f207391cfmr3300754b6e.16.1796422750154; 
 Fri, 04 Dec 2026 14:19:10 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:09 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, 
 Dinesh Maniyam <dinesh.maniyam@altera.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>, 
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>
In-Reply-To: <20261118072301.627121-1-marek.vasut+renesas@mailbox.org>
References: <PH7PR03MB7063CC325305C2B9A92A091EAD7B2@PH7PR03MB7063.namprd03.prod.outlook.com>
 <20261118072301.627121-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v2 01/20] clk: altera: Constify driver ops
Message-Id: <179642274837.2436782.11344513148611522443.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:08 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 18 Nov 2026 08:22:16 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[01/20] clk: altera: Constify driver ops
        commit: 98241d557925d5f348974dfca1d1d45030c688fc
[02/20] clk: at91: Constify driver ops
        commit: 9eca26f902eb6d9e12f10e24903e19390f70bea5
[03/20] clk: bcm6345: Constify driver ops
        commit: 4c0590a19e60a44164f3e4ff26d7241d98def980
[04/20] clk: exynos: Constify driver ops
        commit: 543362d46a82a5878e4731138d0dd92c581ec31c
[05/20] clk: imx: Constify driver ops
        commit: 747df98367b33c7142e8032eebd299585618c5d0
[06/20] clk: intel: Constify driver ops
        commit: 22526dd6729ba915c059438bd9edcd4e7117008c
[07/20] clk: meson: Constify driver ops
        commit: 07a8c03d8f2f4dd34858cf5ee9e1b47d905e2c94
[08/20] clk: octeon: Constify driver ops
        commit: cf59ba2dac7b504bedc9bc49c4c85c658a27d2f4
[09/20] clk: pic32: Constify driver ops
        commit: 998483f27bc6616a524352dbe1ebdb9316ee7a17
[10/20] clk: qcom: Constify driver ops
        commit: ad7364cf6add0a404364ce90d6a54c18a1de5a29
[11/20] clk: sandbox: Constify driver ops
        commit: bbe03fdd03d0d46c14ce1d6223340cec9bb7767e
[12/20] clk: sifive: Constify driver ops
        commit: 0b57a13f6895784f3c399255069d47c6b4637920
[13/20] clk: stm32f: Constify driver ops
        commit: b14f1de6f485bda77c9d5ec7654a7ee9eb3b1af3
[14/20] clk: stub: Constify driver ops
        commit: 8755e6305b1f35a7e500be9567bd89396fa9a5c6
[15/20] clk: tegra: Constify driver ops
        commit: 1d8a326907442610773bd2cf535fcda2e4fba195
[16/20] clk: ti: Constify driver ops
        commit: 615fd18a9c9b42671fdf25d2b55baeb6e546ba38
[17/20] clk: versal: Constify driver ops
        commit: b52436d91c744de2c272f2240b7f3caa512c98e3
[18/20] clk: vexpress: Constify driver ops
        commit: 27922ef00ace7409e6aca7e09a36d734da54ba47
[19/20] clk: xlnx: Constify driver ops
        commit: ddf463127fb7af4d374f55586472617e3b98aabc
[20/20] clk: zynq: Constify driver ops
        commit: b1d1c0e51ae3076d6608bfd33e4dfb5fef40c2dc
-- 
Tom


