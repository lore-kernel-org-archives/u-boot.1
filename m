Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A4F606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CtKxx3Qx;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LBhR4jMS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0955B60AC5;
	Tue,  8 Dec 2026 15:35:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id imxhxUhMWQft; Tue,  8 Dec 2026 15:35:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0845360AD2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744105;
	b=HNnPDxXzyYUJOds9U8nVWTnn0qi3rbPH6IYnpERE7UEC8/sIoQKVblcpmp7EWaMhCqgi
	 nmWjXwXnEmhEdwLR5r2xkToDW6z7XkVSprsShzGpmpZqI/x9NolSNad+Bqz3i45vBcizu
	 5Vg0Vm2UzjhD1r9dEjr7ymzz7Ip9WjJ3dOWIJUeJRDC2a5LpqB4vuMa26YagQjtrF1CZk
	 Et1QvxLJn2gLf1mIjxyCmhEtKUNVpNDjvP6XR4z5xmHeQkNXjMjxNQfBWAD0yTZpmFK9P
	 NVGbAPVV3xXJfJXbWEOspb/K3Z2C/21uX/kDceqpXPCy/iH2fJCckjQdPrlgOj4MUWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744105;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1I5MwQlrDqh2mTxdIy8Yygv+sRjq1wv9k1VNGkslGdc=;
	b=q00jQVUXtivi7o7RizLqTsHWGpaOcHA0iO33tJQx4fm5Z3NJZ4kzx+eRmrE4QL88iXvw
	 Z5F7EQY7yD9Ax8A21gLVJycNvN112+Kvrn4XS9NFoANMspyahxkZjgir6P1FRlUJhNeZR
	 x4dIr+8rD+MSQcVgOVyrygcuP2fg6w7DQsqVoC6X2zVs2yB6dQqS/VzXESfcKR/aCaSsl
	 /2zJ8nB0dVGK7sTNqzTgjifAqCdC773C2UlUliPXpWJEj30v7I51IXY1Kl2OL/XCBVGaf
	 kVzuahBjs5r89tE2m/QMm6G/sYauNGKdrzf2eQRboPeaqh0DCQxDG9jlwCeYnT+LjsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796744105;
	bh=1I5MwQlrDqh2mTxdIy8Yygv+sRjq1wv9k1VNGkslGdc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CtKxx3QxPdqg8KOHW2qMD3zYybjSiLI9XPi32wX3oFqn/3emm0z7/6NsEr6kXMniq
	 J4ZU7//ch9LiEMR1MhwV8akE/61Sr85NfCc9PXHtq3rt2OF7DICvJ0BJGw5RBLyQAW
	 ZihDlhRaesYGrsfmOR2ZW80GCBIM5jNBPps3ecc0VzcQpanJuOwMkp7DzD/eHWMUl9
	 ETpSQqnsN+363kxSdW5dqsIKHyKvh798GR6g9ZAqkRRYR3bhMOKn/F9goqrZECiQno
	 twvfCqhONdi1aP0xFXI+nxJRaE1a3OyVJ11mE4nfOjxHZe3xS1rFAlr/5E9bdg9hDL
	 nL0WqLj/Aio7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0845360AD2;
	Tue,  8 Dec 2026 15:35:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E8DDF2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DAEA640536
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oP1-XtFXqrwT for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D56140513
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=LBhR4jMS
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0D56140513
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:51 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so32796355e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796744090; x=1797348890;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1I5MwQlrDqh2mTxdIy8Yygv+sRjq1wv9k1VNGkslGdc=;
 b=LBhR4jMS3ztVtZv9mm2PL1dOao5NRD7KJDNDkPW/5mz4/90KN5NMjk0K0lyiknGbew
 IIBNov06TXA6qyvxbK915aL5jLWIEHGBlFgNdTZuvO1Ml3OKFmOTqBCgCTvW9eRNjFHD
 6g+usYdC3Q0cBMXf54nCk+LcW6J9XvxAfWLCDxi4w/FOgtEzx54+cisOZVTH+dT9uW2C
 KeuVm458RQU3woEaQZwNqG7cLVLQsAxzTTlycDNW3MIJPqzpW5N66+jWuq82a8nty0Ws
 z+ZWMqHuWnB6Y1C+pPmepR76OzTp5U51NQoltB+lrAc6zhXRbXyntEovXlQJ0c7H0Buw
 PgkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744090; x=1797348890;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1I5MwQlrDqh2mTxdIy8Yygv+sRjq1wv9k1VNGkslGdc=;
 b=kn7c0K+wHuTTdzBadtLHsNydC3rpiGIbIjgq5QeYYYTYtWfC6FUq3QW4qE9tU8xpuc
 s1UvB8SikNa8NgQ6Wp95zZoAEOcpgxBQuuqLWsaUySINhLx9bdQb6jSk54ZWIH+Qx0Bj
 Kw/gla5yoaep8k2BGKYg83OXOPdA0ITNuT9XqMDxiDBbaAhmtYPVqO3LqPHcs9nci/Bl
 PzvQvcpsfNq/+C1vEHvkzhePXTt5loOdX6cwbd1ZJSfW5qFk+1fXoCVnpJlUzzDAlQX/
 MwLxqNBkcNn4dI9kvTuMtz2OsfT34H3RbxUTSQ6ZDFDMF/sC1QtkS8lXHu0kjwut54P4
 ojIA==
X-Gm-Message-State: APuU4Z+bVZqMGziyYvqZ17vojD0MmLkQkAf1tQh8t2kPZBUBw5IuY7mn
 A4MP2VfutxVRXxaVM/a74HIKFRCmt6BVg/f/XwzAczRTQsRV/ikkWggVx7nMBJ5gQyo=
X-Gm-Gg: AZFdTZci6+Yn8S7wsY4tvi5kI4oeMj13pMyEKcgq47x+DMck6HgMLuUKIP++flrMuUi
 xlNgsjiPltKGw5QDl4oznVRaGof3aV2buWiglf7ixIi5o+8UeM4TS8OtcxmLa6zVr6n1HyIO3JC
 x0FQmTFOows/XCFyuefh2hYdLkNUO+Hu7nIHJBONwkPLvkA7WmdckkaKRzGPUrlM6VFQNJelJy1
 wwFWzWNVTLprhDQUh9iUzeJWpiFpN+xkMV4qewLIizQ4jPOlSBImc8p7iY5RQxBwH7gyZFKs5jV
 oVBq1//sbddvV9DuO0gYoPk2Xh6Z8Y/9hiss4z6d7VlnXP4C8dNsyRVTphBY+KUlywJhkKtOOaj
 eCuw0TAWfCF/C9R5zCyyoDx0ZAjh5G0dpxeiF1ajL3S39yaSQEgo6tBfqEVPMZXXGHwEDaj4vSj
 GZPF34jj93Kpmz85mXkC5sEUS9AC+K4OTTFLsrscL+4WszO+UNOIRKnUIPc2y4YxASHk8h9cHxq
 N/Xxbkh/JYleWkO+l31HC6K3l1d/+5Vuumw2L1nM4iRAMR0JI7c9u5lviYbDEWfheXFm4p5oVjE
 OXhB1Z1fJMn7xvb2isj+XWHu762+GLkXnue1Orpj+MYs0NNf1aE=
X-Received: by 2002:a05:600c:4f88:b0:4bc:4de:39bf with SMTP id
 5b1f17b1804b1-4bc04de39dbmr91787965e9.14.1796744089949; 
 Tue, 08 Dec 2026 07:34:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm102110425e9.14.2026.12.08.07.34.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:34:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 6/6] configs: spacemit: k3: enable UFS support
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
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-6-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-6-d806b6d2db00@baylibre.com>
Date: Tue, 08 Dec 2026 16:34:39 +0100
Message-Id: <179674407999.208986.13513348655620093734.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744083; l=331;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=lS9cyu299LK9bDjev+Hw6k7H9/5pBEZ/GTuaLOz0L1Q=;
 b=zHb9aqiAXXg2aJPb4ZX0HbDE9TJ/jxi1ECayo4lYy5BT7GRgVpJ6/62Zv7ZsrpuEK1NLzZFB6
 UAp9n1Rrzc5DFPKFZ7OusJUWR4aaELiCfAsTUaWEpmcF3TbRRyg0TIi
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 17:19:00 +0100, Julien Stephan <jstephan@baylibre.com> wrote:
> Enable SCSI, the UFS core, the SpacemiT K3 UFS host controller driver
> and the ufs command, so the Pico-ITX UFS storage can be used.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
