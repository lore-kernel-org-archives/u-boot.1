Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00161606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 22:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rc0j2HpG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sf+Qjw4h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C75B060619;
	Sat,  5 Dec 2026 22:19:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kFM4qDckMBcp; Sat,  5 Dec 2026 22:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 294A460627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796509169;
	b=O963rP9Fe0PvS2Vyxywgius4TajWyocnKodjzDrfLKDEVfVa8QTwvpZUPfSqFFbAfyZW
	 809Kc0ox+WKVV3QMuEek6Vpt+jm8TeTGwAdhnwx6PiCYYXnyZLUqFPSGcm620ZYYxHCm1
	 FNXj7y7fMh/48P2BR0nmjBvAQf/siu1zCuEMBuWqkr5EXfhg8K/zF+im5QaPIZ08fihS0
	 kwed4BiEu/eSPRBgntiaiLlWd3Ppfr76WRh3ASa6zinM5ekKz0ST12DSGTL+/EhclfbDN
	 kulnnGCeaK3Clw9MzPaE2ydp2tNj/SJjj1R9t/Bz8q9lMWTbNGL6bUfxnis/zPXyjaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796509169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vrubyVxFZvy9YLgBby10IkqEqc/O2rnndyaAqoOpEmU=;
	b=fYyD5gzpQsjv8x67XU4x2bacbuwWlKXco0VCyXy5wmer0Kk4Y78W2t8b+dqb39pd1CRZ
	 L752p0nDfrRgg2VTlByaEL6HH1Bggzh7ohpd+yzvrkLTRU5BZ1Kr28BpZAtsF+I+RK+bc
	 IelQhWCDu+ODPWJ+mrplj7VNEmq+cy2CN6xH9mpg19FRjgjPlNwr0kViiOjd/MxARWfOv
	 UrP/y9ftFdZ6QH54CRweXtJ/dJOBbTFC4mP9MymB46OOUpUi8LHFM6Rs9QI6aVXk5yEOl
	 gsMuC+a/+plyVjjQReMN+cnsys0VZSD3uOtap5ezaqRwvSQOf98Z8fDecp+vY2ScfQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796509169;
	bh=vrubyVxFZvy9YLgBby10IkqEqc/O2rnndyaAqoOpEmU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rc0j2HpGHNpj4KyzkOu+WHis6VeBiOHdzArucwPcJ21LoMD66iUg4hMN/ThLXdxzJ
	 +cwAWBr5PBfOdiJ3zI7CfUG3cXag6darxQczYtDOgV62bs86crIrEsGwMBBu2UtfQH
	 Tq6yk+MqNZAvcXd4bskm7Ccj1kinbeAIE5WqbYW9LYjeAbugF+ovxZE/4wy6PdDg8o
	 D30dbbdFQKV3ivxgZx5A+LkJWXgps4TkvA0rv0b9rsiWumihWy1CcqtvN0JHnF5Rr+
	 oEWHQyORgF85qEpzzhRIIAp9EH70ewIu95SvjvnB/pvYhL9hvj24t841zoLz4McF8d
	 u7SZ9jrFN0ttw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 294A460627;
	Sat,  5 Dec 2026 22:19:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 158C72BD
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:19:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 014F440063
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:19:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fQ6wTVGEIhFZ for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 22:19:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1B6C240052
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::135; helo=mail-lf1-x135.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sf+Qjw4h
Received: from mail-lf1-x135.google.com (mail-lf1-x135.google.com
 [IPv6:2a00:1450:4864:20::135])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1B6C240052
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:19:25 +0000 (UTC)
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-5c398f25ab9so48898e87.3
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 14:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796509164; x=1797113964;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vrubyVxFZvy9YLgBby10IkqEqc/O2rnndyaAqoOpEmU=;
 b=sf+Qjw4hDZ52c5GEp5/WjzhVqk4uJXDrEE6pmwYUqWdVCS2cqUIPTBzJZjbD5Ek7Ac
 XpYyfyJV5TGhn9WerK8vCtAbem16CmerZSEBpUt/LIO7nux2Fg3IHTTjJswcXKPa7MVU
 1bBnwKpPW+Sehs+FducF8hiyGiQA7SASoTydPVnDafUzS/k0ashNCuL6lwHdbSEe33HS
 QsA4rBd2lmyvr+WRqsGEIppwm7dI8Me1RGRVwbk3TcKH2EuVsL29l75QETlq96FrnB0o
 QIS8xIjM5TP7F1njbpCWiysK9tIUxVtQM/IQZFEqr16ZndeXzZJBZz9EAu76OupGv6F8
 I6+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796509164; x=1797113964;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vrubyVxFZvy9YLgBby10IkqEqc/O2rnndyaAqoOpEmU=;
 b=rkuDOjaC2OXQG7mJPO9HsIEk8wYeQP07QB6b0XgF5FSAoK9SEmWazIjYE+9AAsDgeB
 KWTJU3+AcgKKzLhiMrMVqtwqbJT9cShpi69PWCIRmc/u4mAM1+A473eFCI9LIDscdaRZ
 OyF5DUrFIHOa/uYy7kuZp28vT1iXEJZcbxrMnOs4dIVbrba5Vte5R6Slk2jrvofpSIEU
 ZHSoWN5VHjK9hJe4PMPyGbbFe4ttN2hENALY7myPPjjAHnhQn0ttCrsPiOsKn+QmDP42
 FKPsPOJJg4r1R9bzmJpsdGvrQIMcQVhcVgj8qHMchLqm3zWylZklEKhclJDMlqApFMq0
 Pt3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHlL/rgSSnLEMMm2Ch5rWDA4XC4BYe9c4u+bnLeXHDmKbjHqDiOMeuFQAIjAx5GPkMFjNrU6+o=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGe5KG3P5TJSjcRiO8ZX81njhjFvFrMT9GNtYuZOYmGTMJIdssp
 TwbwqKwl6Eg06S2MCR67FNm288CVcJJJUESQXJ7jl3Exp9CPlDpdaO5yPeFiEym+V83nIXRcFYz
 3SIVf7ZTIAFmDz88N4DTiSi1FuYmnkkQzRqXC
X-Gm-Gg: AZFdTZcpWGa7jzrtXSHcVI7E0MLqMWKWzOV4rGten8OqTBskYm3bQSKzGfliD8qedVn
 FakIrZXzs7CZLgWPNeojH9qtZg9jm4QBVi+FBmewWIC/BMH1QdlaBWdeUMmQBG2Rgaj4e97Er5P
 mhKk74aLOzQzGA6EXcfXvJ8Rqmr7W9LaCAzM+2iafv1B+VLjOTscf/QzFLw8OOd3fzuZ8EN2B2k
 uuU16BpVMmA67qgIg/aOHGirSKy+wzZyAyvCy2MOoOA4ZqaQtlFXv9QbO4dstUXEIOB4D3/RphP
 RZtTZZCfKeE65MXQ4tANZCwRpRx422s/lKY5Rj27Lcq0R7p5Z+onyigR6Ne4VfLkHff2lf5fXt5
 r5Vjfpcpc++XuJ/ro+1cIsw2msL5Il22WEBZy4fK+Tx6EfjN5PEqGn1Yxkt3C82haBrkRm7zmhj
 ycE1r79vhUekmJCnn4I5I6d/v/yw==
X-Received: by 2002:a05:6512:1283:b0:5c1:4cd4:8bcf with SMTP id
 2adb3069b0e04-5c3862182a0mr1744192e87.45.1796509163688; Sat, 05 Dec 2026
 14:19:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
 <b21b69edc98b027efadcd21e4b0f708e9e74093e.1795694935.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <b21b69edc98b027efadcd21e4b0f708e9e74093e.1795694935.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 19:19:12 -0300
X-Gm-Features: Aa3M54qS-TFGDHJILrHrxBlUpqn6vb0-TOI5x1DbmOqIDXnf9KKASPH67qxsyz8
Message-ID: <CAOMZO5AK+EkA+GtSS-yhUnqQwO6N8Cyb-b55gj-mmskFE1ok+A@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] power: domain: imx8m: set CPU domain mapping on
 probe
To: Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Stefano Babic <sbabic@nabladev.com>, Marek Vasut <marex@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@ew.tq-group.com,
 u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:
>
> The CPU domain mapping registers and bits were already defined, but they
> were not written to the hardware. This is necessary on the i.MX7D.

Could you mention in the commit message that this also changes probe
behavior for existing i.MX8M boards using CONFIG_IMX8M_POWER_DOMAIN?

For domains with a nonzero .bits.map, U-Boot now sets those mapping
bits before issuing power requests.

Did you test a consumer that exercises the new register write on an
i.MX8M board? If so, please include the board and peripheral in the
test notes.
