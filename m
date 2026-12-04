Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27136606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sQvXAgmF;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=TjyAeajg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EAB4440EDF;
	Fri,  4 Dec 2026 22:19:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kz-rGhfzpQHj; Fri,  4 Dec 2026 22:19:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 355B140ECF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422764;
	b=SplvHXfSMpeOg+IogHESYYthoVYN5T/77ihRsRiFwiRIew3ukaO2VE9auqi1Lg2JQF2c
	 RP5/hHq99UtWIhIbKYigEOsTfVewv241Jz4W+hvCOiu43ftGlct7nWJBXriiN2TDl/QwC
	 Aekjmffy/oqwGfCg86A1sSR1FJzrhTUVz+u0+HKg0rZ+huWgzznjNiQb+YKABirnA82hx
	 93Z5ciyvY7hxT2NNhQxP9N0ABPcdoHpe1M0al9wJQlaNoVlf8N4EzeQzPOsaQe0oZCgCw
	 NHgvCV3YnlbwOCDiFPoRHAODgTMfnkzVwTqV/SnWS0zMsACN76zBfFSa3UkYBRMGtIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422764;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lwniQyZd+VMBpAqMGqrXxpDzN1X0yuBVneQJuRtE14U=;
	b=GPyOfqhwRWwOAM2Ek8ve3VQ4se08EJWhGbwi+3IdR8vLrEjEfhrqZAdITbgYjn7/ifLS
	 WDfYUYvzyTVsmGDiRTWOGSrAOaxFEedN070ebiZikYUFJeb9vSSkxJb6Kgl7jFaQLQxwI
	 bVul8lIXsDWmggeA3doHE85tcEiHQLf7aZMdBSqgKiutT8bPBLA4M9NJ7n1Lc+qx/EuFb
	 N5sQkVyHGUF0QNCFuAQsjUu9k25g0nRWJnGxENrSblSzJ4wBcOssLIOBP6rdaXpFAxgOm
	 bcuJB5dVQm21Akdf+P76j42j2uXaoNoqL/rIY7z1IeQqte7DJIHdnC4bxKoTiryNNNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=TjyAeajg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422764;
	bh=lwniQyZd+VMBpAqMGqrXxpDzN1X0yuBVneQJuRtE14U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sQvXAgmF8UWlAklGKv1ZRDOrlRc99UED0wJ2w+olUyjvzYPGnZUJqBPzCX54yfDPA
	 MoOpceqlxSfyBWa6y9JVDRVjYrv8LXroxSnNzW39fx2cLJGPlaiH/yKO6tb5OWDavJ
	 CK1um+0X4L3ElmfP3li7TaqNjt26f5iJt5MkyhKjc+jbOixMgLB7kLH3PlysedDV9v
	 A2SamPqdU3kvdvFSSS7P9awOKXLpFyak0bmtp9ayx/cFj3pP6a5glwL/9QkDpu2dBs
	 HStv/g4Np3EeQgKpDPTionjGaXZsY/Znicml/FqEvNnLUFBKmWt5wNQNOyAKxxBKde
	 H+Aw8BihpT6vA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 355B140ECF;
	Fri,  4 Dec 2026 22:19:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E0EE4E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B9DEA40ECE
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UGI81d1nRBQN for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B6A040E1E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=TjyAeajg
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com
 [IPv6:2607:f8b0:4864:20::236])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1B6A040E1E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:21 +0000 (UTC)
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-55650fe1f0dso874392b6e.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422760; x=1797027560;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lwniQyZd+VMBpAqMGqrXxpDzN1X0yuBVneQJuRtE14U=;
 b=TjyAeajguGxWIQ7V7cSr3iqm5lSXk7NoItag9nG1CWwspA3HMSB1iIn4BtjfdZBiIv
 FY0X0dYQGhhyXBXKwBvpO6h7iiqasc131b40dBMcWd2O581BEwFtb+Vg4r7v3dYtOPgc
 yOal3BWwutMfY3Fa44AUOx1ueyqGm7ksgQQAQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422760; x=1797027560;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lwniQyZd+VMBpAqMGqrXxpDzN1X0yuBVneQJuRtE14U=;
 b=keyCXKPla5CZdQG4aaESerNG3qXnZxIaj3dhnsbOe6v3DQXBqc6CF8ALQcW72HHQYg
 1PaT/o4ts4yg424V9QRErIUC5VK8sCUtHg2IyeepMiwHVscgB6r95unoFRd3kG2bHE8+
 CS4uAqztS+gZG/dnO55bBmbINoNMn3d5scRrLh78V7O3eyM/qFh5PxOr6G/vN/whAZl2
 +IxB7XiunmpXTK5vSFj8cosqHovXbSN6CiPTgzEADUE46ArkwWE8k3OpShYs2oBvXGMQ
 8L+0MN2cOSSYREJUN3hKUChBPc3GdumvR0mASXfXkjQwyx3h6MlIu8fxTTG4NqiOweDt
 eZKQ==
X-Gm-Message-State: APuU4Z/Ic3vp3fIRZ3fyUeIvquSeZ1B2U/KVRkDcN6PZUKQrSsdfx3/U
 y77QB7KYta3kNplHsnvDVd1kor4YbPlWol0q7ZnOy1ZCnNqCsjicMPJZhewA/rbjgA4=
X-Gm-Gg: AZFdTZdw0zOpH5JQ3hxB0Q1hc/z3ITBOjBx9CnZPbut2zmQFdGbA9XnmeiC7/0grulJ
 BKPsh2ktf6fglNwF29ugv6X37M+cJ03U3DuxeLHqYFGGGYpMSDpgKJA2zrs8FCVNNONYIJsTt6o
 WE8vg5E5LWeLn0nvA00kv5Dsnvryy+jsZ8Rpw0PVFuWbcmzzHdwtvFRK8a7yvkFnS98IVIRFA0d
 bjDE3OAaoTvcz009zwOqw/ORbBO0TjeIfikgpolf4xVPZ+BaL3b8hkIjzbzdNpU0H1y1yO9ZtEf
 OUmHBy3vZJZVeLSHSXM6arK+zcyLnYUik08aZyA9MMfc1/Yr6POtHDobbbLotQI1SW0ivH/we7l
 7OaJCgCw6hY/fIHQv88toZAsegrECiaLWGrgxXm3xUKWQkiSZDDEpSDDGSRp52ArPDLJvMv3vRL
 jV25uejdrHL6ARNrrSNC2maB6qvHyngZ/TF3p8oHVw/wqaBvZz4Kfawm0gNCQeRpUBRIngtm+Ap
 apibvxYeiTEYDvUuEB74LpAfzzqGomfBlGGtFkyt1puOUEdyR8d58kHJ17Fd6fAurmpO828GJCq
 5MVTPwnKvdtAqWCLP5XOGzzGMdI0c1++B3TlrFCDHDl3N2RV077mHX4pwMeonb66K0yZtPF/u/O
 gyWCzxvg2R0yI5LkYVLb/Kyl5YBybMrIE7yeMbkeSE5kNsovA7+MrmYogY48I8/lxZsIw7RfCOC
 19tovej+EZL+Y7WVZ7ay+W0gOT/uyqHA==
X-Received: by 2002:a05:6808:c3f2:b0:56a:dc07:f216 with SMTP id
 5614622812f47-57f203d5b97mr3452035b6e.5.1796422760709; 
 Fri, 04 Dec 2026 14:19:20 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:20 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Bin Liu <b-liu@ti.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 David Lechner <dlechner@baylibre.com>, Fabio Estevam <festevam@gmail.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Hal Feng <hal.feng@starfivetech.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Joel Stanley <joel@jms.id.au>, Julien Stephan <jstephan@baylibre.com>, 
 Mario Six <mario.six@gdsys.cc>, Minda Chen <minda.chen@starfivetech.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>, 
 Peng Fan <peng.fan@nxp.com>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Stefano Babic <sbabic@nabladev.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 uboot-stm32@st-md-mailman.stormreply.com
In-Reply-To: <20261116174226.3488225-1-marek.vasut+renesas@mailbox.org>
References: <20261116174226.3488225-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] ram: Constify driver ops
Message-Id: <179642275771.2436782.11523789440703779423.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:17 -0600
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

On Mon, 16 Nov 2026 18:42:19 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] ram: Constify driver ops
      commit: a5bd04d9e95bb47e9de70f209e00891c68f98091
-- 
Tom


