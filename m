Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB62606A331
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tV00ngjn;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mNavOxXU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A77F58222E;
	Wed, 16 Dec 2026 12:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3KxeGby3gCxq; Wed, 16 Dec 2026 12:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A225882230
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424275;
	b=JA1TXxRd6NtiVycNT4sPfmzn9bPCtwEN9amH2sh2XEBS585CrqOCH+kGnBipRqhMaGGz
	 FFWCiwnoWOKlA7vau6OnpRNhKD5/fGr2VS2czcjiUorb7W37rLX9AmBUGD/LPYddIt/pK
	 udP+NB1ty1LH7M65Tv6joIurrPOf/vv7fQ4PHR4XCJdzPRtVVZiRDhIaY5o3Jv2e2m23i
	 t6/nkv1haetwioyRur3yeksjVbsV5STFlrGd5r7aRqs0fgClYV48yUrNo24qijPPCOAm0
	 7BZUzi1edApPvRpmJjx/efbus9e3k2CmbR9Yca/mN5vWAwuibqxZxzzsah+vTtUCveg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8E2IGaz8+1UIFKJNqBzNcCDeg9am7OKFv0OcGUIFv64=;
	b=rJ7SmNWh6R0q0MfbxvUBeGMgskRRK2FmP/7WE8nJprQiqGRePt/wqe6gTWaLAT1jQifI
	 613PKOvacmoTv5R+OGTLhuMTaMDhCgk1DA1ixGMiaL6K6zgNENsHfaA34Dy5nqC7dRJo9
	 93Nwgx4e0zcTWBKza2SVbbcC9ThxPoQOG5nt0QVS5OyqnuP8K+CYBdIRuMj48uLxzTFdD
	 9nMO9nK8DgnQRvbUsbkwln6FVISNPykPqFkA/ul1W+giK1x4FAwvD3gOdXLucaPW74zUK
	 U3tqRthi4+eNMAP8ZFuNeX8EN1+oLtR9GVw4xexRpUk62OndcX3isLrNFza1l0CixUA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424275;
	bh=8E2IGaz8+1UIFKJNqBzNcCDeg9am7OKFv0OcGUIFv64=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tV00ngjndZCbFAmviavyVdvX2WYhgzTkHJLYguasbi6JGPXEXfHDFo7HyIjwcqshe
	 iu3ePChyifXIH5jpi+i4rSFVpA9UUc5p02HFyVS05fOwL050XB0xZYN+5xfMse6rpZ
	 djolBOXwMbPZLGcFjeby0bpOQNiEvHdSKdgycqN8TBLGlvQVL5wV9SdG0BzMXtJiUH
	 FOzDsMx4ZTdhZjRWP4vcFOatBtVPE0zT6F02rQxA2glj14HGffdIf+Pza/wO5s4DWT
	 l7fSnvHsbk3vUlWjTEyBPZvhN3mjqX1OGTrJ/RrHM6AzM+9dWkLUT9Yzy+IIlk+dWp
	 WvdDvBnU9/G2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A225882230;
	Wed, 16 Dec 2026 12:31:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40F2E372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26B514069C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5qt5zW6195iF for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5B53B4068D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=mNavOxXU
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5B53B4068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b87a92c17eso2322141a12.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424262; x=1798029062;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8E2IGaz8+1UIFKJNqBzNcCDeg9am7OKFv0OcGUIFv64=;
 b=mNavOxXUlcIs9fJo52Uk8x0Z7lelPfi1RxJ8VAbw2osEo3tLCse/AL+2+EtyTxe+4O
 YC9OG2yUXtvy6nC/fAaGdMbhhkxYJxe+kP+sd4REFhDgHjPkv2JQcoRCP0PlszoRu1FS
 Aqu0ZAxa061QnBb+0r8wgd2H7Ld70sqGjccv36RY7T2gBQPUERjgdyVFaQ1egrGCUC8a
 RHVlm6gPQigIbj1EBwFJTRhmqBzTg2MZm78KuqQQpIsRimIeqFU3+Ua2uP7/Q7GNmo7J
 wmCFUmD14nXApW8ztaO+zQyGgrwjk0xQ7+RqgogkMg5WtTt3vQqQPNZM3h3frO+eyBVX
 eoRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424262; x=1798029062;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8E2IGaz8+1UIFKJNqBzNcCDeg9am7OKFv0OcGUIFv64=;
 b=cTw5rb/VzfKRU+J0w+z64qSifTC1J3Knzlwg2FCgET+KTXlKBhZhmHfAR8OziKpquA
 P28nXBXEel2KSxMjQ7xKpiCDBuLo8j96RjBu2I/WKiFpn/ornlY7Zn8vYOpK9d9UjQMU
 1n9Y9iG/wJIcI2RKoVVenwYdl0kmxpb3iyKWuzT17VYby3qKti21QbTLrH1bjae0zC6J
 6HW4E1hhRldZZS3nPBvMM/5hvPKvmul/v+wdIYj92zW4BM59l0C2YqZDeAby4iKoIHgE
 ZNAH1v5r2wxUza96/n4gTjqxnUTaiT5xficj8wU8v42iYwico7pcjYJ4JqEMYGl5Ddj7
 4bXA==
X-Gm-Message-State: AB4q+uHA8uGttXJnPba2ez3gUi+jlVOw7xc5IwF3DnOIPNBf0XeLB0TU
 bogISUqpn1+JpeOEpqQEJdtldqRJCt/LWYyFeaIsU43IomiTHyQn+kbOGihBt5PmFzw=
X-Gm-Gg: AZFdTZffwZ7V0wLMYG/dAcfq7ZBzPc7EXzSSFoVOmIMQRLqBIY4v9TSR7gOP/8snk7O
 RsbFUGyJD4xLKkd2OKALZsxZ1dU2Pbu3b10mMIQ95Cd2REd92GEm0c05eWiWkg8kFunIm/dBX/e
 Scp3LemMFydEVXCTQVWZUlM2195p5Ak2FqOW2nU3Fj4Oir5u6NnWhfRzIS3uIaq007WRl34ZP4T
 7acOLZkZtVQD6TncVKPDbg8kz8qaOjUdkl+mR5ccW9ECAgf7EiirwYfNsFUmOxHZqz3qzEfrs3F
 WcsY8bImCLkagtOQOJ/bP/TM0WT9IKB4BSCFmAa604Ut0MGAR86f4rjbxvssFPPZMpffdXJmgot
 1vl0aD2S/qtzQKSGJLkBQIhVA4OCPRabbvwhcCQ253PNOpSHhP4uQcpV3ubiV+GfOvVQpeMV0ML
 MS8cuTwT6UswRVfxMM9zePJdiq/W8MxSrkfvW1c8nqYb9A1qg2V8qxrduBYOrd7M2ge7zHs7ChF
 HXT0El38mix7YQPYque4hWCboE1iT+s5gmIu+T85yMllbMYviK+tFKfQISp/+lkNNy9gb75Dngj
 qFIx8y+DoZyJ9KaTjcikxhLUSgk9Xbu0No0vMMMj22aWdmX+dJggsNEcEwgWquBss/GT4I0M0Di
 FoA==
X-Received: by 2002:a05:6402:2807:b0:6bc:ab23:9871 with SMTP id
 4fb4d7f45d1cf-6c960b5a663mr1267146a12.21.1797424262098; 
 Wed, 16 Dec 2026 04:31:02 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm5281931f8f.31.2026.12.16.04.31.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:31:01 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:46 +0100
Subject: [PATCH v3 09/11] arm: renesas: Enable env erase command on all
 R-Car systems
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-9-50fb07d4d3f4@baylibre.com>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
In-Reply-To: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the "env erase" command on all R-Car systems. It erases the saved
environment, so the next boot starts with the default environment.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 configs/renesas_rcar.config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/renesas_rcar.config b/configs/renesas_rcar.config
index fb9c23046567..eacf0dfa612f 100644
--- a/configs/renesas_rcar.config
+++ b/configs/renesas_rcar.config
@@ -2,6 +2,7 @@ CONFIG_CLK=y
 CONFIG_CLK_RENESAS=y
 CONFIG_CMD_BOOTZ=y
 CONFIG_CMD_DHCP=y
+CONFIG_CMD_ERASEENV=y
 CONFIG_CMD_EXT2=y
 CONFIG_CMD_EXT4=y
 CONFIG_CMD_EXT4_WRITE=y

-- 
2.56.1

