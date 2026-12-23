Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C902A606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 08:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EooDX8a8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SW4AKros
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2926240AE3;
	Wed, 23 Dec 2026 08:49:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6OMVCBs8FjAL; Wed, 23 Dec 2026 08:49:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D182440AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798015794;
	b=Aqcxos9+NovkL0+XCd+y9amrHjiyww50MdX1Jh1vb6aYbLkcRnWJ8UfXYHXpnLsr2VQd
	 sKdb1iWE32ngEvECO3BdtFh0mqF+LPPWC8F7g2miFsvOnwtJ1+1u9kcbiBQmCcuH5UJO1
	 y+TSideP4J2AErZzsgn6wCH2wRIVWpd8rbA/DMiIZp6qr5+YMrFondll1YNVSswArltru
	 ntNypZE5RFDOhNkX3lGWnOECX8qc0DcaKZBbm5MBvU7DxFrln4kF1i5jBbUOU1KpDxb2Y
	 phKNsZPhjTf1UKUuW+Vai421avGKydlVBdRBBbT0RwgTifbWf84CKoqgruHOsAO2f3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015794;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5GkIY/KqzcVI/zp59VvOvnI941mDrgINbBXIRi62Kg8=;
	b=kxMexEFAiJFlyQ71gMe3PmysxN00hcO52b2HUieRbLsAw62VFkk4e88dsyaJnSTKKOpQ
	 noJ/LwV8BRR0fPJn5xxcPNA1h7m3tZ+BD/fdEWrY1Fu5ymbF+vUmaGhyVyGZ+jyP1pKw0
	 64fQPntZOHCjiaGq95KkIRkrET4d5XvYBd+1WXZx5UVUtBtrsQHhWDnqfHfd36nXvd/cA
	 aXH9aAaAfWqimXr/KgrjAGjuw784oZEAaLF+paleE1zMzb8okCVQ1sOTrNyrjhKJDtLpr
	 zMZ2qkwEJQYqw1fhXcw4RbX45bQNYaJYvmZERn+lrnjRjUINZbypD9U2Dmcakh/s9/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798015794;
	bh=5GkIY/KqzcVI/zp59VvOvnI941mDrgINbBXIRi62Kg8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EooDX8a8Me0iWz+W/bebY3MSYLaSsePpyRDiQmbH7VP1KDwR3FA5I9HaOUaDRnCQc
	 GmMotLIvXE4EdiDdPau1bdmUtGrPwE1CWq96bPOtlhBAbP3RVNEkmVLky6AiOxwmAV
	 ebiqsQ9nXZrO0kQK4CnET60SEA70QYE1agB7X4IgYRUTra/YTQWjJ/QPJKu0fAiJvE
	 jIJUu74RHkT51ESIwxEYHukFNwcMqTHysS6X4tOkom9bBGM7Yhongx4eyR3lqK6L5y
	 fLb1ez338ZZfsnessMtywuW/l2pDXNrqAvZKgVj5am/PIMjUeCTugqOrwhqLHp5MB7
	 BWsSe8NY5IO1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D182440AEB;
	Wed, 23 Dec 2026 08:49:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ADD4D345
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D0B580E6F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uaQ8LL00AR8j for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 08:49:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AF63580E51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=SW4AKros
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF63580E51
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:46 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso13402255e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798015785; x=1798620585;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5GkIY/KqzcVI/zp59VvOvnI941mDrgINbBXIRi62Kg8=;
 b=SW4AKrosI++5LpxnOjIr2J5qXXjTZEfrKxlQ4bBhJhx3gC8xkuXXdE6ahIFSp5BS7v
 pvxjARe/TgSzaN6buP82d5zHXrOVxdbTNXcJOsK76sW+n4yh0pubwoZLeGbNCB1k/3oe
 nETHBq6H4LppqplpzuN0BRkBjXTAL2Svz2xHzuiJEvjhYPNrbn7C9eltPSTd53KyavvN
 9acmNuENbRQ38lrtjswCsHcaY9rhvYT4DMmLWF36fMHW++5DWvw/Nlx29oKaGVc/l/Zv
 OGEpq1tKdTN05HNKigSCQf3i817Y86NninsMK8wq/z73R2JK6QIFvdRYLvpIyrjaOWnM
 QzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798015785; x=1798620585;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5GkIY/KqzcVI/zp59VvOvnI941mDrgINbBXIRi62Kg8=;
 b=qDe2xzXYlTXzGJLbDnvhZri/jY1iKx0Rq8TBdmORKBFFvwwaWdfCdAFeoIIW1OeDW1
 0voydxR2L+DUmxD9dTWvVkWWKP7dgu87wesI7ijlbAn/2n677iu0rAEahOCSpKOb1Lmr
 ZrfXR30p0nxVVbAKtJfWtaEZmN4UcJyyME8gR34Eal3Jok3eESvTn84SaSsqqm94BtvL
 E3Jz94jB5Q2ig2UqcXTCTlxVwN/GQcnxy0zhEnb3IOZqpRlReRhh+sfv+JhYRv0zyK86
 lRarmO/iU0xDyAqlsk8ykKrKHfMgK/tuyOhJUnnLVxfXV3l3OLUvac47cBblEOjraXR1
 xi6A==
X-Forwarded-Encrypted: i=1;
 AL+hErGJaVJ+V8SS5OA1X68sBZ6D1Y11cGTbEISKJiDmpZefRAaAIFg4HX3aeMemNxI6bqWpXhms8Rs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGv+9dcxs6RruCS8crpP4143gEcf0XxoBDsw2ZUs2obmlo7b6bg
 131JGyIYSnqn6rJLQA+yNDHEubtDL2CsHIf26gPKlQzyNn+egQaZh4JC1lTT1OzcaUE=
X-Gm-Gg: AZFdTZfXMGKyreCi1+JIAW/1WETncFkeqE7LKIXleOpTP5R+Bc/JsGtoqsxKn487XaC
 xo4nkBJvBpuHxyZNzQuHsXpn5DUrkB9vholE7qmdqBI2i7UtSFxUHdUoQSK1tU2HyMwuWoJ34Z2
 AP+skNeUg0S4VLvTCNjxrfyMS/HcSp8wbiY5Yzpe/8IYLtKv3kEM7nuId/G4r1ssCzE6piWO+No
 GaD9W/k1kF6qNG3gyR/2oAX6OE0155L5knDkEUJJGw25vn57+PoO3sQBimCe7WYmvjLHBM0682X
 X9+sQsdpECSPRMJrG17Mn28uP3w56zd6hb3F2KjXDPYmTvTmPBjKmsyLkrTXk77ZfdnHoeC1G+X
 XQg0CprFf/DqH+g9Wh6uCnb2R6HvaoprDhl31BfTqtWJ8MULXW+6aiEbLXm8xHBHEO9d9u5o+2+
 RY7jWc7++bQeR33rLJ4+WR7VdXIGEaxQqlgwtnISPLDo5182lokhP7hsZGhR5V2A8xJfAJACmjl
 l1L3QCcdLCEAGCQPMteIh8OgDop3O6nC33+gcDP1bqJEcP2TIoX7YoJDpNY3xVWLKWq/qAxrIm4
 nfnHqupuFEjb/JdXI9qPhfUvmpR03MWBPZsO1s0V8HGduPVey331TiSEhID4NuUFdlsyY0Nwvmc
 n4qsNUIU2VVo0Pt/MxaHRsUIvuXrYbxqZlVGcCwHWCnZjfsBl3oRmM0bwyCVhp94MsuGBm7wYeA
 V2pyNGv4T6EweKjRKBvmWaKQ4Oji9xtv4=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:bf11:c3cf with SMTP id
 5b1f17b1804b1-4bdcf8a0e7dmr87179465e9.16.1798015785245; 
 Wed, 23 Dec 2026 00:49:45 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm24531013f8f.24.2026.12.23.00.49.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 00:49:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] clk: mediatek: show an out-of-range mux selection
 in clk dump
From: Julien Stephan <jstephan@baylibre.com>
To: David Lechner <dlechner@baylibre.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261218-mtk-clk-mux-index-check-v1-3-5923f0b60818@baylibre.com>
References: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
 <20261218-mtk-clk-mux-index-check-v1-3-5923f0b60818@baylibre.com>
Date: Wed, 23 Dec 2026 09:50:15 +0100
Message-Id: <179801581566.183772.962752494795995288.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798015818; l=465;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=nlWT9eFS4sKEDxGCZM8c7znK1U/mpyu2iIyp1R4yqII=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QGOAvW0JfOtCzvbYAqEWWCLI+Fk+NF3fGSGTS4HZPYOo1RfMssGpDD1AQZ++fJKf04UHE+fd42h
 3Lq28VZhVXAg=
X-Developer-Key: i=jstephan@baylibre.com; a=openssh;
 fpr=SHA256:PPc8djUi3lnQXuiRHH4CZ/icbEYOsksrEsOV7pDEmZg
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

On Fri, 18 Dec 2026 17:51:43 -0600, David Lechner <dlechner@baylibre.com> wrote:
> Print the mux register value as "*invalid-<n>*" at the end of the parent
> list when it selects an input that is not in the parent array.
> 
> Without this, clk dump marks no parent as selected and gives no hint why,
> which is easy to miss in a long dump.
> 
> 
> [...]

Reviewed-by: Julien Stephan <jstephan@baylibre.com>

-- 
Julien Stephan <jstephan@baylibre.com>
