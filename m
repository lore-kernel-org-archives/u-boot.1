Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEEF606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 08:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0O0WK6Db;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jVjNBB3q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6206A60A86;
	Wed, 23 Dec 2026 08:49:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wNIXDonVoyWT; Wed, 23 Dec 2026 08:49:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A8125608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798015788;
	b=Hn5/w5mGYC2tzL1Z0kS32V6be3dEsIos5ztDMC0yVXS6RAGPkPaCHZKt3DOHU0ea7/gX
	 Z5nNkYv3Y/FuyOtdx6dgpvuvhRJtyb2oyfHcwuwe3hQUR+u99Lqd0S107Em4fHjgYnB2Q
	 dv7+9vJIvLx/GMTziL0AXUTWaj584VKaevSjdXR/tQV3TO3ChJElfTyfqiAfovGUC3dpi
	 Y7jI/x/wK7RNDjYCYZUR9hQ1t04ij2AjLpqCcDybBJqme6NUBYWJ6MHm6cRn004iheuRp
	 pdCbSE0JxGDaEBToter7RnJtVH2theM4PZgNruIKvz/B+dtK+en6XQ+kQVaBlXuuPSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015788;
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
	bh=nHOI07N/tdU9BorqK7DQUqqA8gWIoMGhnnnRfauwlKA=;
	b=bXNiHj+XTXvcuWc0Qos7oQJgD7rMNQ/eE5knMAJ8DjNxXD1BHeIE06oMaxq2BekEtSPU
	 /pgK5G9SAbi8vJeZkKbLvI2i2MlzU5M5JWpvPj4dQ3IJ0No7AKQ/DpcWrQPkkHIHS7stJ
	 PpX4N9xBKpGBx1N+ZA25fhEwjsCKmGf7YwoAjdufjQdR0RiEA80RvJRa/9gkYmgFeOwYe
	 MxYT/RN5EDu4ZgrZCXHLoB8zGOVrpSvBjBEu5d0h5EwxqnxlroxPYZPwXUhnVg0qvvODs
	 hXUXE8Gm14YgCk+8enLbDotrLRBpe4Tm135i2bMtmmtXZdDB2cJ1qsmDdz9YRs+vciQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798015788;
	bh=nHOI07N/tdU9BorqK7DQUqqA8gWIoMGhnnnRfauwlKA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0O0WK6Db8sk6q8KGq4XMpXr0Zyy+KSRMVLQ+mzhTDznLqs7jYFHs3NiHwG6pDYr28
	 BvD/PU0RJSLFElgNI/Ix8/d76l6Bt0fSbXXmIPeTcv5ESMZfb2x9BcL5k34qS62uR2
	 HJxkP8ripvRmlV/krDaDoIVJNSRYG0cNs61di87GKSzzG/4nRmdF1CP8Wn8R57Uxa9
	 YV6v7squDQqFOFiXblmls8o/aCfMuS/83XEjPbsQYXkOO4RvWzL2esU9gRXQcjQvTa
	 JpdnQjui4e/2O/B3yFVHRkXRsp5ZcR2H67wuXXm7skSYtdGuu0usxdC2WEZiv93CsV
	 esAia09RLzgLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A8125608D2;
	Wed, 23 Dec 2026 08:49:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 399D835E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 36D9480E6F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p-mydPmUQeCm for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 08:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 302DD80E51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=jVjNBB3q
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 302DD80E51
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:45 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so13310075e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798015783; x=1798620583;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nHOI07N/tdU9BorqK7DQUqqA8gWIoMGhnnnRfauwlKA=;
 b=jVjNBB3qD+wRjCZLNhfAZVLY14YLd7Cl4Unpyi0OMFrW2MFeg1IZ2gNVDy4nIsCMpG
 EZoDgbRVr2mHhTfnbYL+j0l2s723JXjSr9/vvX47B7y+y9QLgInCJ0DVcN1gLvrU7xZk
 OggNfV/7JLkll4CasEaBT2KtqO1LtjoiF5LRKjhiRRbk3/wR1ZhRNaYA9Q3DQIggCkw+
 7O2pknN5OG2LBanO79d16eyVQhLGZl/znHBk6ADF7CEU1yKqJOMAgkMTe+6JFKL8sPvB
 QHOnWPee9qEy/gDjRZmQCucF6720+em8snUzOFHuVxgboncyHWM8nFmLNZuCHgrgeexy
 O4Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798015783; x=1798620583;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nHOI07N/tdU9BorqK7DQUqqA8gWIoMGhnnnRfauwlKA=;
 b=t6oZZC1HebqpB88s1Q8gdWfoAwvtGeenXR5TnFRj48AOJ8tDG/Wk1k9QT9i/WaKcUE
 KuWpMVp4zVUwsfFRtybtSn/9ncn//hpAjLxKT7PEPnEPpcc4uQ6DSjlSVkKitiBe2WRS
 ztbfDHGlA8FqyrhK51qv5zdBDT6pQ9675UxhiKgLORn12w4at84d9WAUiaE6+QMB9TaP
 UA6Aluw5CB0QQWo/H7fqAqjdJuS1d6eEX7Lsj376//1GSOUkR2f2Yp+pfgu+7GNLUXd9
 nkyPJlaGTWMG0hSQD9v4aY0ZtluxlOG+ffCldp6WNeVIHre4x85yy/kWIbHdcQ9FhpF5
 floQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE1RCEx7z4vjKMLtyMznDT8j+NUnQx6BEOPblWijBG8qNmVS1QMY7tW0LicHPPacC9x2SuJqmQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEcom1RDCAJmAQkC9TJapOKz4PydhfC6k7wHdYcLUMzAAZeVf45
 Qkn2urF/nf+BBC9LzhVb+nyhWkM2g0J7Wsd5TSWSsWntK75EYICeUs+EbL06j443lqY=
X-Gm-Gg: AZFdTZeWwZwPMlO4UeYwRlIqvq8jkCybhYDUmDFbsdwT6H/vca+ARK31Pkav8+z2rpM
 1F8gqg8HWvfPam4lqQj4Y3VZYrM30ycdhsovkuGuntz/+OAGRFgwANck/MXJvY92SbD8kAsy5cg
 BlD2IGihYQ2mmlHn6DafATSOKYAdv6XmMG352TanS6R53E5imr8rZEDcGJCwHSN1u4TSMfBZdD/
 9ep9ZdT/G0r8u55M3+Kjb+RRLVOH+P3eOImOtJ/WzyZXP6qKEFAk4fJcaRDpIdrVf9fZfo5viUe
 ez9n2LtIP+9f/n7wQesGSI3wKbMJ21HjwdsM/VnswyhMFosjGPy1e+ftZFbY9yZuEkfqPOeChpS
 zUEjnz+xkme4ksqKwaPBWxt/j8rLi0+mF10gL3cBuVP4oYyTGNWe2ymyEzP1TbxSW3AqlnUTc9q
 drF971YtWdjqRJPM71pPooQQ24Mki2iysEPssc4ap6M8HZIGAYa2xcy5O5KPKHNDQveLpK31gt/
 3frPne7XByr/Z5xtDXIozBK5VpCDKNgTqCOEm6UDmxJBSaU8gyVscWI8LVDpLY5CyjBlNgNF+I0
 FeN5zZmbpxByDie+mUb+auBvV2YZFiGVgxj9o1yUo3qmjMRP7LMc2/XXyK9vkEZffkJ5qfdF9Wr
 hXPGVlU3RgGmuZlF1bmRO9GwmVhQdB32H0Z8sCEMYamSSJO3L50OV2W7/KF4NJeEMlTHDqcdO8o
 Nk+xxiC8xV4qG6VrNqf3IkcCmzOEAfxaA=
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id
 5b1f17b1804b1-4bdcf8aae73mr78980545e9.14.1798015783633; 
 Wed, 23 Dec 2026 00:49:43 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm24531013f8f.24.2026.12.23.00.49.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 00:49:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] clk: mediatek: check the mux index against the
 number of parents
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
In-Reply-To: <20261218-mtk-clk-mux-index-check-v1-1-5923f0b60818@baylibre.com>
References: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
 <20261218-mtk-clk-mux-index-check-v1-1-5923f0b60818@baylibre.com>
Date: Wed, 23 Dec 2026 09:50:15 +0100
Message-Id: <179801581563.183772.3371640506427714316.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798015818; l=435;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=jZiRZOHko6NnTa5Z1my2fYyx/iq9JLl88Adq5vgo1yo=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QEXynNpWt1/aQ0bN6VNWgFqIOJt5uEEiQQCaK+Qe0jqbOjuZgfMWB4okpycxW1JnIh0S4sl1HCx
 6GsSOhzxzMgQ=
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

On Fri, 18 Dec 2026 17:51:41 -0600, David Lechner <dlechner@baylibre.com> wrote:
> Return -EINVAL from mtk_clk_mux_get_rate() when the mux register selects
> an input that is not in the parent array, instead of reading past the end
> of the array. This can happen when a parent array is missing entries that
> the hardware has.

Reviewed-by: Julien Stephan <jstephan@baylibre.com>

-- 
Julien Stephan <jstephan@baylibre.com>
