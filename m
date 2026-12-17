Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC53606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tf6vk50l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPcsKYHh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24F3C60B6C;
	Thu, 17 Dec 2026 08:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qFI6M9pp4AAB; Thu, 17 Dec 2026 08:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7804B606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495539;
	b=AJl7G+KnLdLJVKmgOWf6qsGK4IkQsLxaCQihrVC4kg0h5+6l15inB0EO2tCuncncmTOO
	 f+RWGSv9KrPQeUVzajGum4rdre4s/+ybnxmjpng5mytx/qHNj/ATFG++mkXRxvyXbNBHb
	 DR1XCipTkpzlGOMbyD3BuQoGKgwcg4mzifMBEJct4Q/li0MYBLUMauccPufzdTwXQhNqX
	 Jw/gnC2ccRq5FmKH7tm8tNEY0rzK65tKPPvMeYHpL3bEUe83ygB4Lxyece0W9kJIws+l5
	 o858hI/u0xdCD6S48OudvdjYkyZ+7nsHoykU7cP5ndgxvkfDeJpl1SEVqyzbsvJggJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LEdnPh6qMH5vbu+XQNgntPsX4QQJwc+tOJAZ32YgRrw=;
	b=FrafBC/SH2TeC1bQIGYyW2gVYaQwwd799wEn3Kc06sj/wpEbGWhdJaarUd+ZBj9SM0a+
	 cji6Ar6siB9T5DDrgEZ7+viStBzbNzbz3c8JxA+AIShaKCknoGc+Z8LtRSjr2chP0OH8h
	 ca3plYZ84TpD97YfhDYxKh0CY+kV3Salox8Av2XkWZdz9hts/pq4GMKhxaUNoiDVoSdWh
	 RBRIdFjuJSmZenCzDuitz9EprjRDWVLaq3u0GW9nx07MKgVqO8hzpJyvrNiV7DLg25Sy8
	 tT/sZG8xBmWU2/yiE6HsSKGMUjG1OG58wSYqyM6U6z90gfu/ysrFl8toCpUasd/B5WA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPcsKYHh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495539;
	bh=LEdnPh6qMH5vbu+XQNgntPsX4QQJwc+tOJAZ32YgRrw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tf6vk50l0qdKruRJ4T0mgXPvh+09tfsTbIqwRvkG/VlxK/83q42D/BmWeUi7v10Zb
	 MzPZrs2sdHamQE8XmBrxn1yqC9kMp2omz9I4/1XaYvSGfsC7X8OD/YitHffpdOsp54
	 Nu17/jj3oWd64hSmP9pZ2ty/PY42rpT+9VVY/Ve8YfOOAyERbY59OWMVgexHxSSsnf
	 FSmUMk2W6bJY8Rqze+hLb4SRr5yU8qV6355XKk8DsRjLD6p7nQ7rRMTq3W4rEf1udP
	 ggBgzkE6DruEwc5z/hJTIRYFpKRbgg8ho7akF4q4qJcNwcSk3reZTiBUW4z63rO6jd
	 qryGiE+YGUBdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7804B606FF;
	Thu, 17 Dec 2026 08:18:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BDE631A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A199460B5D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k3SgTS_6mSBp for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:18:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D79E860B49
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=EPcsKYHh
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D79E860B49
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1ACD1403CA;
 Thu, 17 Dec 2026 08:18:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD2E1F00936;
 Thu, 17 Dec 2026 08:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495534;
 bh=LEdnPh6qMH5vbu+XQNgntPsX4QQJwc+tOJAZ32YgRrw=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=EPcsKYHhRIl8CNBAW8kLSKCnzpWICaAi9Ml3qel9suNXL1GJXoGGttYskbtj4+C8M
 Jmx1ss2okhaEmyk6XD6O188z1mc14Iih+kl4DvtRvYjJEQFD8Hx2Oi8wwpofTLP4Bi
 7H5DYm8nTY6UHN5mYCJUmr31iFQ90xodzhO9mMgrnj+iicOAPn7Zp9weYCSe+9KAcO
 cNfwLDtQ//1pxT4MPjyOg7weQbkN3l2v0JdU6ltN1awue0h18ccFoYYhfTkOHcgpIc
 dOyY2/jOfOF6EFPEz0YdbG5W4WH+ERtC5694bq7HlvjKq7JiGnA3Mwxop/cE/rMrkb
 h3OnDyl38kPuA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/6] phy: qcom: add SM8750 M31 eUSB2 HS-PHY driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>
In-Reply-To: <20261206-qcom-sm8750-support-v1-3-097c8842f1c5@gmail.com>
References: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
 <20261206-qcom-sm8750-support-v1-3-097c8842f1c5@gmail.com>
Date: Thu, 17 Dec 2026 13:48:39 +0530
Message-Id: <179749551948.26825.15755100195548502808.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=351;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=7mVNgBiwY9ytvlIRND+b4jbPQyIuVVpLP3jnuYGxsGk=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZz26FBmjHDSLKVYu6UxZeJ1IjEP8fInF7zkfFF4pj
 sneceFTRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExEIZjhf9j9SJ92q/mm8o88
 dn9SLK8PrRBTC7p5UDT3mNDzkoQ/egz/DO2cL02dJn0mLDRNuka3X69+W2buHxGJ1ocNi2vuyZ7
 nAgA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Port the Qualcomm M31 eUSB2 High-Speed PHY driver from mainline Linux
> drivers/phy/qualcomm/phy-qcom-m31-eusb2.c for DWC3 USB operation on
> Snapdragon SM8750.
> 
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
