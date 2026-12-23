Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E047606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 08:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pc704mCS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XI8b+L9k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 56D6A60AC9;
	Wed, 23 Dec 2026 08:49:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tqUVqAXkVctN; Wed, 23 Dec 2026 08:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7607A60A81
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798015796;
	b=c+75DdBwlRAzbADcvlZXjFfcKnTVd7AkVtvz8427gX19Ak2IlC/LpqvlTHPKYj8W0oW5
	 UmnlrSh8SavtrfCby9wF+cKn0DDEhFfJb/S369lg8X5jHgTUqBqvtGIh3BBd6f2aNMaS1
	 +zrLMWerFtcdEEorL01HpwBOhWrQw3YEyl4ednpLx+5M+t1XTVgCFsB6pHXUSS7bqkN4l
	 3L7G1f3e2d7xVvq2ZAlfxEQ6a+19YTU0p1hWabYUW4ppHCO2VCuGsXYFVzFEV2bdYJzic
	 UJ3nn22S7E02wTS6tkYnBcD0yOiKBpTDmNXNCWXK87uPpfJOrFbBOmiqYpJIML1NOMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015796;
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
	bh=v5A5TnzK2HZOPO/hz1RGYem9NHem/XsfrCW6kBTom2s=;
	b=flLacjuD+N5UfUyc+M35ud3xR/WJMzhMVs24GLX3M2Pf6vZwQTzx6eCUReDh0hKxBUtN
	 uFhCf7ajIOATwy7rHx17icPG8AReyQ8GP8NUgEqmpQswz/eoX+WyswFQaIJzhc16T18Xv
	 qJaCrgxaZBVW59jtT1Nz/ewvYE2S1865KMElThafrHtdbMOIk9KzSqEx/lf7xXtovcn3N
	 tv0+i+wKSbRqcHekeLTgrV/J4PxXd3sc0Z/tzPHZbNky/zwUm9VjqNjTd+Z6Jdk+6791l
	 Yoim/8jhE7y0GCTXHSXbbADQRnfpwEDKeFgE+DT/YlUxNHm5+KXHkZbyULZgr7/Lacg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798015796;
	bh=v5A5TnzK2HZOPO/hz1RGYem9NHem/XsfrCW6kBTom2s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pc704mCSnlTZzBsF6oIB96NI8VPnSe4sOQoVl0zZ8xfLOLn8wiw65jeqod+67hDgR
	 p7yRZKTxiwoUGWDGiuAqKJI8a8FLL+aUgNx3fB/e0YlI3hU9wTwgtvVpCqaSHG/wVp
	 qxX13xTQJWA7LkRAGA2BCchGAeuNgDtVxvXPjbP/lLFy8d2LsdoH2Qt8dWwA8lnPeD
	 RNHyttvWIspPapwVyNnPQ5PDZe3jrkFMSeccOVzk7JwFARYosJCslfSuJdmR9Wxf6a
	 URC3H6V+mlOLV9Z/jrRCUUvIXB1nN01q4VYNWUT0Lfkfx0E29hPvgDTF1soYZQq0ug
	 QOxCSw3tE59Aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7607A60A81;
	Wed, 23 Dec 2026 08:49:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F0C6345
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6BF8240AA9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CF_3_iQeZJFs for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 08:49:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BD6040572
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=XI8b+L9k
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7BD6040572
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:47 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so12783455e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798015786; x=1798620586;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v5A5TnzK2HZOPO/hz1RGYem9NHem/XsfrCW6kBTom2s=;
 b=XI8b+L9kDxP/+vITSAxaheHWv4sn7jbkofRWVY5fE8FHYhx+yP+Jk1dGQSyj4V9Y8i
 sKACVRM1WH4o3v/pde/Esuy/Qc0G+ZOF4+4AOTYZba3uHaBZNxe6QC6mJ/CxWgNeADDT
 HafjAtQw+NUfIy5K6Hy5lbfsG8G2iuSa6A6gQ4TOm6fD1HbrGe09yt+CIFGOZ0TK9XhV
 pa0f/+TIRVaOaHtuKl/ZsnzVNux7HoadRf9Kcy1+JpP58rDmC+mQouM5nGiLS7MLF7u+
 dYYM+HE6joxiJZ7p+eszTibEf41Qpo3qvVvZ6wUqsCw/HPSAQLug/sTt2ww9vffXAsnx
 0OzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798015786; x=1798620586;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v5A5TnzK2HZOPO/hz1RGYem9NHem/XsfrCW6kBTom2s=;
 b=chCDcZJhWwFNefXcG0tq98XzqifJM1T2+g+mybXaaYWTokgso3jG8SlACit+obCF72
 FmEDqagxWM4ASXx5XMLn2AfST4uix/OxqziH0DmmCOXZYi2qDUrv53OqeRW67fgtr+vm
 ujGdorR30xcEblhWlNT0lhmArQuE7y2hRRE5iZC13J6IQ90aNGTIvaUlOhTbYuK9OvVA
 8sFNQNCcWN5VH/xBJm1kEPKhGSfneLpn4w7daB2S6snwJ9ejxO4LwaVKncxxff0X0GPq
 iQTAzYFvCshOYG8kEze20vsR0EXzaf6s+WgvWS+6aVXAcV2wEw7yP6gxSZspaiW6qTh+
 QVCw==
X-Forwarded-Encrypted: i=1;
 AL+hErGjxFnFsOPjfoRREjB5q5fKG9bc4xp9+xY8Ao/aWjFekwVCt/BIVUXgvOHvczjzcb3EJvOJDts=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHOet5jYtI7Ks3fOqroSW7gvcZP+ewtjr2IhVSpm29iXOzWsFkg
 4LUZTPeNSaUUrM9+yJs0ONgdlPt/d55ZUmSljXulqJYIBujdZrcSFEnFTNWLqNifE9k=
X-Gm-Gg: AZFdTZcfERXD/AeZ8PyarV9EwrSCEa1AraRC5Vfpk4f0081z3zMm1KkVyhUsJpNPJp0
 ymUe29vvUQIiyRwmzTnb/cFAJNQTiw1Gt2U8RaAVxh5pjzZKKZ7iWpGbymwuemP+WpQc5f9npGS
 ZBhd9PQOn0xu8U2pshrShN+spKaEjmo/uwuW0JueUmB3PSFlKIIN4yXi7/wZ/6Dw4RVtePhzeWD
 jM8PaYmdzG8zX9A4+TcnyPnHDPT9xUGjs0VeF1oo5NUQHp8qDyRIEqvNpAVQ+lJTZ3u6hPSYiQC
 Q2nhP7gynT3aWBkaxvVFsZvnf5IaRD7B2Ftp2MyGozo+WEux1mgL8LLgCSB/C3Eq84Mmog0975Z
 tOl8MKm7JnHukULUMbRWJ2KkCg3zcdvZ9nAnL04qAmWMi9tTBMrgVGgSIaBoGKB93hy06uN2KPR
 AnhHz+S8egeM5ZGdjQ2zVfff1O+qi1PXOvsvSaelia4eHTG37V1DEAUJ9LZuD/okACRCb2CkJP6
 7srPiJcN60GHYoDO4t5+Z1sRpSzE1PxZG+4FTDgIo8MaeaPXOF+ckxYumucwgbbAL6y+mpbnHAL
 J+Qp4Hzt3+7L1FauZtvJalnzY50lDvtdqPeEHhNvM9Ie2pWUPvm57Em2U2zloEFlUIH8U+Nnaz8
 3zarpOkD8z/S/XXlHfFouj5kGGFtqLL01xqV8TPW1kuIi9sa+VptQipDSVHWoI7ij8HmvlApUAp
 dpkZ20ek3+UuvKgvxEfK5eNuppLngNYoA=
X-Received: by 2002:a05:600c:474a:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bdcf8b0ab4mr94478485e9.23.1798015785958; 
 Wed, 23 Dec 2026 00:49:45 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm24531013f8f.24.2026.12.23.00.49.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 00:49:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] clk: mediatek: name void and same-block parents in
 clk dump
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
In-Reply-To: <20261218-mtk-clk-mux-index-check-v1-4-5923f0b60818@baylibre.com>
References: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
 <20261218-mtk-clk-mux-index-check-v1-4-5923f0b60818@baylibre.com>
Date: Wed, 23 Dec 2026 09:50:15 +0100
Message-Id: <179801581567.183772.5766276533373069215.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798015818; l=658;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=x8NBMJlzRH84cs26YdJJ1hE5j4C462efYDL4EL43M0s=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QP4hg3qxQlprjAd3MuoBwyuIHoeYZowvLfzEE2vEhZpJoJ4c6GZil+msBhLB/t+M8DF9KwE0L+X
 zpWmAzLfisA8=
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

On Fri, 18 Dec 2026 17:51:44 -0600, David Lechner <dlechner@baylibre.com> wrote:
> Print VOID_PARENT as "void" and a parent without a CLK_PARENT_* type as
> "self-<id>" in clk dump, instead of "default-<id>" for both.
> 
> A parent without a type used to be looked up by rules that depended on
> the clock tree, so "default" was the only fitting name. Now every parent
> in another block has an explicit type, which leaves only two cases: a
> clock in the same block, or VOID_PARENT for an input that the driver does
> not implement.
> 
> [...]

Reviewed-by: Julien Stephan <jstephan@baylibre.com>

-- 
Julien Stephan <jstephan@baylibre.com>
