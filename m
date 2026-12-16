Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD549606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 04:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ATlK8xg+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3a326Gj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C94D60D91;
	Wed, 16 Dec 2026 04:11:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rpty9HsmFH97; Wed, 16 Dec 2026 04:11:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DAA4860E2A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797394267;
	b=jeXRVnHU0f2VEME1S2Bj2jky4jOxALp/yv6WSjthSDlPBxrGGql7zyS2sSpxNCURreS6
	 KphZadm8QZo2gHthAzrJDrQK7gjjjLxAP+XscHN1xKmKYivwdawKZ7NeUunyUWnL1+Tk4
	 4mzqO7NWH2LClgxubU0LhXsp1i90H97cqgnH982iS6YV5pImosFJdF8yzeMaEVVyvf/Zt
	 T5nXDRLflj+sBKx/cIJNDQzkBwAo9islGH8tvDWKKxGvavq2CXzKMUXafe5f/DtDS+ttd
	 +YqkKLJ2NrT2ZiKIoa0twGjozz3JPTZ/W6K6UxEXiOWNZAriHvlHv/U0PoFA2ahg4sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797394267;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VGir+IG9P2sWign2Hpr+0J/v5X8/oJmvZIq+ok3HyCw=;
	b=n4W3S3VKQsrxrHGHtq6aTGoimlxNmzX5MbfR+a1D0gn5AK8aUYk9HMfS9pib1WYUR+PQ
	 ESPS6K0Il6hz+QWgxPvQsIa+Z81ujy3zMeZzPypz9Cqxm6K9k4s8kFP6Geg+O0a+Q0/X5
	 nmEm5SUCk8J4V23tBrUra6IlLTTwrPKBatCzEGk5XWNzvajVTXiBm/yphFIHVykNgx3vJ
	 ReRU/sJg/OCDN+5G6MDmx7NhtGbU4NApmGLfxSaUDUo3/u2s28r9WJDkvY7Qei/kgQYr0
	 HKv+fYiRaPy47gCo155RE/HZqZWYPLKIhxW1rRPol2m5JnzEqQkVI5jOxLFwK28GuXg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797394267;
	bh=VGir+IG9P2sWign2Hpr+0J/v5X8/oJmvZIq+ok3HyCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ATlK8xg+onrsGyjHgRQ22KDEHbs3Lbpbll2adWZ5Y+QV4kcbi6T01ZcI6LUIV+ue/
	 GZVLEeIfKqvPMlgrlFoCIh404QvKJ2Y3fKfCDLhrPe1E4o7TgeUwg/GAlnntWJTaiB
	 ULsf3H3tp9TvC8EeCnuqH1PW4HHgZR+3KctyqFy2JQtDnT8ew+cR5fqm3hO8CIeQ+1
	 +EmtPGYc+7X+770us9faRdh4nIMfmvKvItK2sJIEkv09vNXudgFqbWJD0vszyB/c5d
	 F2F+E7K2Gu9UmiGafQ/sBgNcosUZAcWW7UMRN2htt5t/EHyTlnWqQ/I4+BFl0No26C
	 f+dzHaH78AoEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DAA4860E2A;
	Wed, 16 Dec 2026 04:11:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D3A5364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 62F2940681
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jcrQ4yVN1I1h for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 04:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C30D940677
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=X3a326Gj
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C30D940677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:11:03 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-33fb4680717so3797498eec.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 20:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797394263; x=1797999063;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VGir+IG9P2sWign2Hpr+0J/v5X8/oJmvZIq+ok3HyCw=;
 b=X3a326Gj7WlnnYIciHr6w/zhHrhKIVZuQ2kuBkDOur7Xs9F6awncWtulS36gTSokoU
 kH16y9Lc0JeopjyjVWtfmKbplXRBmusQ1ucyFbLOyrr7FhRSTAL/P3cCiKsryYEFTl8c
 rObPOlMWE42w6+bRHqAHKhcayYNRx4XJvf7hR7/XvvYorE9jDGqq/AAa+z8breVBjAXU
 wsEH4x/yghJvsmcc5yOvD+YRbgIES7thc8GWvKccLhH59eFvhOs5aYAL6VXSsjL/Jobr
 9VpXXVQ6B8YNagjCY0QN8WpKO5Hz4EkcVtINVVDWf3Q/1+epr8GqdRjvRrSWDlyUmWGZ
 gEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797394263; x=1797999063;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VGir+IG9P2sWign2Hpr+0J/v5X8/oJmvZIq+ok3HyCw=;
 b=ex18RniRTUDvKEt+9w4jHm9Mfs3HStZqN0la6BYm9S5Cx4EjzzdlbcN/LK5K4alcY8
 WRsj7Nqw21MRincd5NFIzL2EumAoHHx95/8lGPt6qs9+77ghRG1NfwtGAi4wSoJkwzQe
 nOzajoH1lQumUPjTJ2bLI89s1sfKHh5QDF+PLDfyMX2OgTZ76aedt9oZdp66GgPMGNyi
 +HCvuhjwaUjIbUB/CUFh0ONppggKAvgNozjdm7oPCkOGBpCSn5NuBwPcH4Jb/cBtXOfi
 sNDJ38YslDUJgcZrTwAlWxWQX5GqZnRtegnnI6gnvYHbBTyfo/zsimNoBeP0MWWZKX0o
 lm1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEKK/qlRqY5CQyTmPnz9k/G019RzxWeoAOO1hSd2FE1oclFQf1wnTodOKIiGT4W2UqLT/nQ/Es=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uECzV0NqChUJ02Yilb8FuK2Wg33VrncWlWyaQ91Z6Qe34SvIDDH
 Pq9+qKO/FoRbMv08ouUneKZCwFtRfyWQxAG46H0JrH2l0gNPLAGTEv2D
X-Gm-Gg: AZFdTZexKzBhUpGo9XUycmGNF5yNaJFd0xLTich43tRmsFQVo8XhR2M/xFy4RyY3hpp
 pMsPHpamTiTLGMoJcnuBrKkc0M4wqYRyFdQiWn3mhk58VQxgOAsQvH16v/KL3Y0Ch9W3UraxRls
 QF3yS5pSXi1GUhCPbj2ZAubW3iOD4tJxXH0CpjxgJL+2SuRD0Vq0e9dPhEiCBS0bzmmAbBPPEX7
 Jwb/YvAwc048vZCnjCvWoBZr8jgWMnNLIlO/HEf9xr6CWEYIoyEh8PnkZCoWHubomk/da7CQ2AH
 Coj6/UCxS7dlxlwBZJJ0izB2c4xMY0kjg11M9pNMujtzDHcaQ86x32tvh0/R7UKX0V/vkoJoS/t
 /2esH/1IRwIhTACFBAw7uKzP2nycHMb15ZdjajXh9dRB+Xt5vsfnYZKArDfDX+ZbmIXzkfzRgVw
 pTvyoIwI4iVEMuOTY1aVEk0jjcRN+u8558Gpkvm5JwdClBVwmenJZlNAgjr2gQBBF05cTeEn6+s
 W2dyctLQWCEa7Yhi/ZoDeIE9XOJ8XGmjS6QzEpufq/h1Hy2OHZJ+xG+aSax9U150vbxjFTlKNzC
 9M0B58KpOUL7NXWhYmPRE8XHRsnSDVS33mZTeL9Q6UZctNLKiLIw7KZzwz0svzj4QUQldX/LUFU
 HnYSuH9avegOCTCaVcmkI
X-Received: by 2002:a05:7300:6c84:b0:387:48ee:d9e with SMTP id
 5a478bee46e88-38a5760809emr1251258eec.6.1797394262472; 
 Tue, 15 Dec 2026 20:11:02 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm8771440eec.28.2026.12.15.20.11.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 20:11:01 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tom Rini <trini@konsulko.com>, Vignesh R <vigneshr@ti.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anurag Dutta <a-dutta@ti.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Udit Kumar <u-kumar1@ti.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2 3/4] blk: uclass: dispatch UCLASS_MTD lookups by block
 descriptor
Date: Wed, 16 Dec 2026 04:10:41 +0000
Message-ID: <20261216041044.2116696-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261023-series1-spinor-mtd-gpt-v2-3-5d29d32c1289@oss.qualcomm.com>
References: <20261023-series1-spinor-mtd-gpt-v2-0-5d29d32c1289@oss.qualcomm.com>
 <20261023-series1-spinor-mtd-gpt-v2-3-5d29d32c1289@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 03:17:17PM +0530, Vandhiadevan Karunamoorthy wrote:
> +	if (uclass_id == UCLASS_MTD)
> +		return blk_get_devnum_by_uclass_id(UCLASS_MTD, devnum);

Hi Vandhiadevan,

Same test as on 1/4 (RK3588, SPI NOR, rc4 plus local board patches,
with 1/4 and this, not 2/4; reads only): "rockusb 0 mtd 0" finds the
SPI NOR's block device, the one add_mtd_device() binds under the
spi_flash device, and the whole NOR reads back right.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SPI NOR, rockusb read-only

Thanks,
Weihong
