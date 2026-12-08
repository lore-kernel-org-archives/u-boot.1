Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81BD606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tKNHT2gw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VDglBoVz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E503860ACA;
	Tue,  8 Dec 2026 15:34:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ctMRxIHLwqQL; Tue,  8 Dec 2026 15:34:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DC52A608A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744096;
	b=M89U6VloNBJphuAgSaQBYZj2isnDAeohiKxDKh8HvLcvF/iPlBoMJG3ZZ8sqR4BVHsxF
	 6sOjL/ATmF234MGQ3OtupTe6vOMoEEjE+uPRufAjUPfMDhdyd1aJh/OqX8y+VS94NXjjO
	 m5Uw4fGIr1aHa6a0ViOeSC7gWKZo681TmTkjlqizTHdSrl9738U0qL81U9+JqXAurI5lM
	 JN1/nc05SmbrmT+aSs3hqqWCd3XcmQnkvTzsg6Tvr7H90pF2CFqgpRYayWnsgLTmcic82
	 vynrhiHJ/qVrq0L9dBLLXjltVTefR9I95l4V9ete5litnAFEX4cUrPYqNM4A6zkqmWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744096;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=H1Oiu98FnE+cBRt2JVkp1gI1/o+NTZwmxTtDoF/xu6Y=;
	b=gniaBih8Nqh9tThyshqLv5+W/viLYffT7j3z3J0oYaDBDe96nEZg0/Tx8+LOibBJGPb9
	 yqhcZDGDc9SFidoONfMXVVDfQwENV4Ktr03+7e4VJtGzUmtAOnzDDbVuHCEedGJpWfPph
	 +9WJ7kDnOuFQU6uYFWl8Bk+oxWmoNkFu6u8nG7K2Kkz02SDo/RUfAkHCnENCyrIofDmnh
	 liLZbuGPA7Z4t/0PgkX/PyVFN28Ju5lUl7Qw3yZa+NKxLmtIIqDHsI5dQ26ghWtFbVIJ+
	 k70Y8oamtIykefFyXBDErm+/+iJQkv+I2eOZeTrBIDt6qE+nLb0OoqGLiTcRRdhp2eg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796744096;
	bh=H1Oiu98FnE+cBRt2JVkp1gI1/o+NTZwmxTtDoF/xu6Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tKNHT2gwyDzsjQ+xsdVZ0WFi4M5VOubKRLVQcITYGZcRQ2tYecybUHLdehbFlF3F+
	 TxCHqEarYyW7voG2eXV/Rqj1Jv6zU3UFuAuzuwwWr/lLlTHjMb/JPK82yNrflYf9XT
	 oUkUs4k0yU45dHojmXT9tmMBqSLQeZcVOKkUBnA/jjD7Kf183U6B/j369Lw1kM5j9H
	 nAsS7u3H2v6PzQcvhm+I27h2aRoQxJ3rWVlu077Ly0mextXJG2WQ+bpt7FceeW+ItS
	 dzPSf43zBvzvy/CmPz1SLLXc2w1NU++H3584jce3PT0/g9nDxWy3kEw1YS99ne0B/A
	 pMVrLaQXZ3iEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC52A608A2;
	Tue,  8 Dec 2026 15:34:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 401BD317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 31DDF40536
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pU6RtvzmZmig for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4819540513
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=VDglBoVz
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4819540513
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:48 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so36358845e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796744087; x=1797348887;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=H1Oiu98FnE+cBRt2JVkp1gI1/o+NTZwmxTtDoF/xu6Y=;
 b=VDglBoVzKJGI5uqcLNjU94mPfpmboLod9qpJ+2NRboiAJPaUobUE4OO/lD8C7eZA8D
 LppS28rNgIajfXM90fWtttDTJrpzOgQXjIcbGF9L7tXMRrPgDzMdHUMlqhuPjz/Q1RbR
 fe+CNaSSb+4uK5TNKL+kQUN0kMqRnwo2GOjevW7IVbAs71KkhRc8LjTgMJWXMEiADdFl
 OQx0Wrr5BLSLU5YCTfq81S5v/HdFICWCCwpbj7Pf7+XeuCz64GD0JofHYkjvlpmbk+R1
 j2WnkXgOCNfVpVOkmo6+22f7XsIJbdLNnl2wPKTzhY0mqYauWOXet+3IjF/DEGm7VAbk
 gDtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744087; x=1797348887;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H1Oiu98FnE+cBRt2JVkp1gI1/o+NTZwmxTtDoF/xu6Y=;
 b=zn3rQmY2+Kifi46nO1UXWowknUDRS5lqMUG3B+tmhVAIDtdNdA0CjE6fGeZUO9HVvR
 eOK1vLjKQ8bb40/anEkkEYV4Cgbvgd/OMYizF6IX0TtF75iqkapUUqOpRzGdVdjHu/LC
 PMp0qaYMI4qlE6slVIhbR/1PmTsGA7+VC82k3iINSLwY+riQsHYS0RaZYqx82AwpCcmN
 eh1uommEQbE2Ky258h5y5IjUWvvTMsd8QcUYzI5hgNpzcCJ7vOxmE5ke9gXFlYxNRoC0
 OJK/LIEyS0QgtDxU/gDGGVkpbs7AOQbZX/yh/yVB8E1idnORb3XfnxvSc5hpIdEJLIXA
 y0jQ==
X-Gm-Message-State: APuU4Z/ZN+kKGjXO51UhDuNXil9ORXjX8IF9n3An9rvvEU3YRBB7FhfF
 wZi4Y0/SuEJtqgL28EVRXyGH7UVMHEJByaimOcRsD9g0taBWo2Vkl9xW16YVan5NUlM=
X-Gm-Gg: AZFdTZfRHIZFzU1M/pNoAdAHENxKyHt2czQipe57H6l96UcjoCaNNg2QTEkFXIB+gTQ
 MeRgHgaAP/vDmev9Wmrj2FqFJ4Q3s/aBnAKNK7XEiPmRiu6TtowcM/Nr3Dp70NGJUb3cjQsb/jT
 QMfl1QAbwU4EsPmX13gAnnpE+8idlIK3U4rWNS4szkPE9iY5Zp5z36Dfsx0snwxj4NF/gEHNa4w
 boJmtz+L1KmR2J8JarDqbfRVH5mVfHeYj/jyMEcQMDrWb8Dne/DCrpQlJCEH9YIaQ+ow+ktlu3Y
 c9UtOZrosk5UREWeT8sAs1kbU6UkcatyguIRp0mPOrtFYwiJUiNqS0HUE2mDytxsFlH6Z9fyypK
 Ff/CVLR3m26QS5+wt5QFyu2o5cpdjeAsTBoA9U6G8uuCcgqfgvmXzxat/4mVR4xaMstmemMCMt6
 ZSpftn4HV6LJc1XUyil6/GEFdGFcONO1XAmS7v1fY5QV3Fv52+jd1Fb4Pd72NxKIHNTb6Yc1oes
 JCdopulYlHhHQwucEK5Hrb5M1ehun/IMGMBnFDu+KlW9o+xZ4Y7uzwmN6++PJCOpLP6Kemr3uvd
 GiSXwCwRxqDdsxuk5rdg2frxREDVPot6qoF0aQTnpexGwRzAJXo=
X-Received: by 2002:a05:600c:3114:b0:4bb:665f:7e52 with SMTP id
 5b1f17b1804b1-4bbeb8bc05dmr315515835e9.10.1796744087162; 
 Tue, 08 Dec 2026 07:34:47 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm102110425e9.14.2026.12.08.07.34.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:34:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/6] ufs: unipro: add HS gear sync length PHY adapter
 attributes
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-3-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-3-d806b6d2db00@baylibre.com>
Date: Tue, 08 Dec 2026 16:34:39 +0100
Message-Id: <179674407998.208986.18371074234658000851.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744083; l=357;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=KEsXrDV4fRbyZq/Rtcv1hNoFb1gXF9S3UAfJ8AyM8jM=;
 b=6l8Q3CDDb0mOedOG3e3giCXAv7VVhb9oy2vx5/YOIQ8cMtKsyE5gumtzurdGxrrknV9wPPjcU
 0VrT8JtmQKAAJifXgXb9u7Mu1p+FXixXkFeJPdExIAUXXL90Ozv3STX
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 17:18:57 +0100, Julien Stephan <jstephan@baylibre.com> wrote:
> Add the PA_TXHSG1SYNCLENGTH, PA_TXHSG2SYNCLENGTH and
> PA_TXHSG3SYNCLENGTH attributes, as defined in the Linux unipro.h, for
> use by host controller drivers.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
