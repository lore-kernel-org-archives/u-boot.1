Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80915606A334
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 15:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JhgTm9f3;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=q3r6Vys5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A42540B6E;
	Wed, 23 Dec 2026 15:17:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rBkc4_llzaGt; Wed, 23 Dec 2026 15:17:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A38E040B48
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798039052;
	b=Q+mCyumjLvgZ1y2RXVVSxWWIPmU9iYfoM+L1jC0UF5+4Zb3cV7x2il3dcI2E5k+NeORX
	 B2pXK1Sb2Q6aMd+HSgMIRvz/13c+vG3YkKWWd/rolmpr/0jlGj+LyN7a8TYdbVAfnR5Yf
	 3b8A/6fb7ZHxBqFcCdoI48okHuAOHYuTT5IhZW0gpnAUWdoBIx60JYDx99m5G2QPZiAqs
	 bkEWzxWo5fhJPibJVGZ5ixtiGVQuiGZ2JCJKtkS2po9s1rbX+2rtZK6MgkvYIFmW+JOQ2
	 1fZwD9YD+NEtCjPphxqvMVLnclp7nuDiI3RD/DeN1a4Xct1BC8cQq41tcAp456djyDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039052;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7pmAV7yhI9zi9dCijfemVHdMEXTXp45/JTlABWmUGgo=;
	b=G7mf7FRjkGyCk/3N4fYnWdOD1zAk4YHkkUxvO71fLl+PVI8dWfYgJAw0OU93IDbJGQ/5
	 0zF1IcVGisykh2I/Fh+HI/rcrjep6e2o67lxdwGuME2rZ3TEQ49gOUWd533CbSbbgqUeP
	 byvHrFntlMIUireZwLgvi8+BNKzFsTTQxAtfsmHeqRgiKkeiHDKLQlHvq2WVKKAQlVXzF
	 TmohZZZAYOmaj5td6W6AF1o8Jqbbmamg9A+9X1aG/7Ozd/Uzjk/yP0FAHohWKBdzl5qhJ
	 m8VZm03bl38/8yBsJINHU59wmr7wDbYCvhdXQQFrCwfu4ZHnqgRmTapxTmV0qtVeG6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798039052;
	bh=7pmAV7yhI9zi9dCijfemVHdMEXTXp45/JTlABWmUGgo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JhgTm9f36TtqGunXmZj3cx3qmZjFiAXCb4FRrbBbuHe03UNtwcx21IbYmgSb/ysFB
	 LMvbUmjcfqgPwXfSJWuSMkMibZhMmJYxM2sq/qK5cQlCdK6F9ygLJVb+/HNzS30QSs
	 6BPKTZ9toqxkNdmzEazPNNHkA/gxyLXKMXqfMyuqC8X5c+i+D9pRzX6OyQBeBzuKEL
	 VWQe15RQPUixhuLaWp3exQ2nyGEDWpPCE2Y2gGbPDSQSw6m2FNURzHXRCWiyynlYpR
	 96R6MwDUwrbU9pHLvQbpE6Oc8tYTMLcsHK11Zjp1b13Ib6GsN1PMeSRTZL598mkHtJ
	 1AfwTf+d/GnNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A38E040B48;
	Wed, 23 Dec 2026 15:17:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BB4542A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A13A560AAA
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8rZZ_a48zA0j for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 15:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBB1C608E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=q3r6Vys5
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DBB1C608E0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:21 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-8654be80da9so1239400a34.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798039040; x=1798643840;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7pmAV7yhI9zi9dCijfemVHdMEXTXp45/JTlABWmUGgo=;
 b=q3r6Vys51iYMyKDXyhQf+sYxlqy43DGREtMA1YkwoYGRLL53K0l3MS/IuNBDOghHsN
 QKVOfmKnKs4arGJV3VrPFAgJ6sLjXY5iPfw+l9+6o9/OQFg8xsUjRmr6dXm4WfHPk4M1
 JKEIsGpr8tjNzGYl5ht1t6vndZEuxRH1qip6g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798039040; x=1798643840;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7pmAV7yhI9zi9dCijfemVHdMEXTXp45/JTlABWmUGgo=;
 b=HsJLScDNG+JKRqdmMnFsRMdmTYwo8k7wpCQMkTPkR3tazHmjExAT3ga8ix+sYvL+GP
 3IV87dHbRyrrzC4XwaQZMj2i8zg3hiHmygKxl30FuHNYaWY9muP90NnX7pf/Dh90ZPlj
 ENDna3tfM0ZTJTKi2J+unMmYaV9kHGQrNhL7ioiYxi+eFKXlSSZICkeN1Y0CZlMhHCUk
 hzXuZwWj4lTJxlgw6b6EppHUVerWyQUcnfSetauWeK0wfEdn1/QhuF0ZpIpmwvQtaDKM
 FXCKY3zZ/MlQyybDPiQeKjtXZrDvFMKcuKBqj5TUShFIBBTb5E5Q2ZYedR6Hp+JfGyy9
 H2eA==
X-Gm-Message-State: AB4q+uH3YXMC6ISUbVgKoWZzMiHZO7BUaTba1jtH3UFHUeCUOjgLLWvf
 Myu0pJqzP7elvHe45yS2J/c+f+gRt2yk/EkQX4x8VmLLWoostB5ShSIX6duYM1djGqA=
X-Gm-Gg: AZFdTZfabf4IbUmZupfell4ujRhYtK/wRj3cJ9OBhOedGjJPp3bXWyDlJ0mWaI/ToSh
 sMGKFoeJsPjzDo410zjfqC4851ZnA2+O5V5z3SAY3XHLg9BpdmwyAApcb2f/iYBzQyxEwbk2G3A
 MkmbuYQ9mdxjJtwVVSlLnkg4iaKkT7xHUXb+kIZP2fhfySZpJKT60gTfcwjM1pY26GBKfsB+nLK
 Jci2jApjk4+whNgx/gRz6R6aABdTTcnOJWcZOxkrs8BgdQInvQaexMOiCSbCgK81kp6HbB0H1yA
 V2qOL3kSncO2SF6WKqmBLSNZJS3zyhgFWKq8t5rI7UXwCr55lW2jzVGB7wUe/d6mksOU3aBmCbn
 90ei63klDcYDWlmNy0+pkIvF7lHn++F/C3ugc56jWirXNlrJAien7FJ8Yzf32d9M/AexZW3J7bq
 Mjrbrz+GCseFLMegS3Opoa2uKl5P71vfNTYFzv0nW8wG8iVFjRpEMCCmwHdWBRQRqT1iF2jX+2+
 II7am3hSQjRyu+mZP4dWslxc2tECimN7afCMyK4gKhwLzNXIuVZ0Asa+JeM6ehOq598xx91VD0u
 fMjePlOz+r+5VoKDBBcQZvKZZZuo2Ai8SvR0i+cJn1jO0gMnIMr1uPzttcPTApVAXNPHPPq4QuS
 tCtlKDXNRv/ptgs0139Fv2XDp9dvCENoI5V2z6Y0WcOtCTbkf/91jFOc0jGaHvnSBR5x9uvt//X
 IxmTJRXqX2hjMONsnvuHY3ER3crJN17IaTEp9O26PNe/Jz1q7fwkr7LfxV2WmSFuwfPQB6YDQv
X-Received: by 2002:a05:6830:4407:b0:865:c65:42b5 with SMTP id
 46e09a7af769-8668404a145mr4778584a34.27.1798039040602; 
 Wed, 23 Dec 2026 07:17:20 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm14323392a34.4.2026.12.23.07.17.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:17:20 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261208-ci_more_tests-v2-1-84716cc2faf0@linaro.org>
References: <20261208-ci_more_tests-v2-1-84716cc2faf0@linaro.org>
Subject: Re: [PATCH v2] test: Add more tools tests to CI
Message-Id: <179803904008.1143014.11617096844451465379.b4-ty@konsulko.com>
Date: Wed, 23 Dec 2026 09:17:20 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 17:33:25 +0000, Andrew Goodbody wrote:

> 'make check' runs various tools tests that were not being run by the CI
> scripts. Add the missing tests to the CI scripts so that CI will be a
> complete super set of the local test runs such as by 'make check'.
> 
> 

Applied to u-boot/next, thanks!

[1/1] test: Add more tools tests to CI
      commit: 84728e79de21fa84e80edb8c3242d63919c136c1
-- 
Tom


