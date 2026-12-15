Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732BE606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F4thh/W7;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Dz/CtHa1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C10D6086C;
	Tue, 15 Dec 2026 14:13:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VqA7TtXadG46; Tue, 15 Dec 2026 14:13:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E0CE60887
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797344008;
	b=LEjw4MGfc38Iwxt63OeonwFHo+llSMH1UqjoZVzDhfEnFrRmPk5E+OKwSF+Rgp3Gklxg
	 O7Yb/kkjKNBs2E2HX40JTpACTZhK/S/yZZIuf+IiffBFHwgZ61ZMKHc8s+wumzjGxMjZq
	 enCpe0ykhEZbzxVHy86qBDJrw7fNJIUQEfKiRKj/AXxygg6+2wcJjHGCfETfrPIynlq++
	 XOdvImGQY2WEHyzeFdRzAsfZqcSuIXJo/MEgaw0GxisSo6eBdHZSZG7OAhnj62YsTPxau
	 35Syzjz8b06EMhyOnOYay1wEN4tZx1uaegxp4ktHa45M3D25zu4hoqAb7BhOTMtxyWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797344008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ji/hovauxQgoKHA0oKSUgrNnNF2zpGh2r4GANP/DLzI=;
	b=oCdOupXZfuUawbwWZIkHPFwO9H3lUFXoTPThk0Vn5u8UaYNgFoFAoMsdskpPwzi7Ri4x
	 rmn0BV9SZa6MP5r9fstoHKL+DUfyWSP8cQQVboZicS33pH9TrKYoiakiWeFU5dt617YDP
	 2f2VTkVPKn1ynoj2UDZpMUQ/ZmoBNYZqZigMyGhvWLxLmTGpTp7bg/Dyovef4uX+1h30P
	 23ApsS4bMFXoTmkcOlQv0phaVwKC4mA6RE/8isMETi+q2mZeVatQumaC12dXoDjlq99ta
	 9JTvgpYvHpRNULPQ46j3YqN5VMCggUwlCWqzxwSKlHreHKKRwNSVLsVvAQx/0/F/wBA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797344008;
	bh=Ji/hovauxQgoKHA0oKSUgrNnNF2zpGh2r4GANP/DLzI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F4thh/W7IGq3hwSPa1bTIagJsJUuoko3Xni6Yv/ZtOzNFtrzk375y89qOe8vJTeQC
	 JfJ3Um+37EseXxCqqg/YVONhggwah2ccswo5zFhYiGS6rdCcT6VFRUwH7PmrN/hI7T
	 +2wSoX8H8PKB/dplzIwNQ8Qmb5fDWYuXO5vNWXVOa7qUi5BRuuS/uKbq3F5UXWQr9E
	 z4OjFczIf5CflhbKtQQZcBsm2+WBaiVi9NVfPAOgRgG+neRKjpvgFREmbcj0o6/yV7
	 YqqRJvGFGKEZDySf4kypLt5oADtmkX/k+DgoMLuqqQJ3Mj8zDEn64LU5qHgf3Yq358
	 VEvh39jThn3IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E0CE60887;
	Tue, 15 Dec 2026 14:13:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DAE80F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CBE0D80E03
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tOjegrH9ry3s for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:13:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DCE8380CC2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::2;
 helo=mail-oo2-x02.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Dz/CtHa1
Received: from mail-oo2-x02.google.com (mail-oo2-x02.google.com
 [IPv6:2607:f8b0:4864:31::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DCE8380CC2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:25 +0000 (UTC)
Received: by mail-oo2-x02.google.com with SMTP id
 46e09a7af769-8643e3f135bso115174a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797344004; x=1797948804;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ji/hovauxQgoKHA0oKSUgrNnNF2zpGh2r4GANP/DLzI=;
 b=Dz/CtHa16/2pBh+iBEe7LsnfvZx7W3ybjM69zHuNTAUB9m1Yg3PsWv+koVbhYO2+EQ
 lD5vqzTzJ2eESEFsxL6aQstNeOs1IQz6GbvzCI0T71djv/6FqMT79916/2Btc6Dojbhl
 G+kiUe196sg1iVIa3TZbPo1zqjHJ1x/8xUwXU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344004; x=1797948804;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ji/hovauxQgoKHA0oKSUgrNnNF2zpGh2r4GANP/DLzI=;
 b=i+xoO8eRW+dX5QYEYexf1xaIw25QcbjrMz+pTcPn5kOO/j0BC2Nz+K3yuPN6/UvXK8
 xNBDfbnUmtleUQEdh4fY0DmkQ0CoM3HDTTxc+pvN9XMnQaPeNlL4cBmRWOIXrh1C4JR+
 1/v1OQ/dC2dp9bBsfLDNar3cqCvkGYj3MftH8No05NjwCb95sN2bpmVfxtj+EIgNX99O
 DpV3wvw5cfASAuPMxy9jJFqNd97CXRcq0tkbp/kTFn8Q9zEqtfPTB4fizBelpVQagrVC
 YZTJYJZ2acFB0ZUsTXImGwuP6C2FiOwSxrqjy6skbHF/++tv8eKROl/ZmZAXRZPbIhiC
 IjoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGU9sDLWGtzsMUT3duSI07b6PK+xICoXsaVgu+i1cnrUiGoJPqKVSJFfhmlB/9WX+eZDrk4TwU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+XvNngn6pr8dhy9pUWHh4U93FkAVtbTFlxvXd5nkfZWHsbnRzx
 YQxohZNb0hmGU/W5w4/FIiqjCLQVkhb+0RwaK+KvVA1yfeetZVopnM30CxRhypKN+WM=
X-Gm-Gg: AZFdTZeZPOEePuniMnC9bfEhtHJ9T0+wd97sqLrrXnKqhO4PqWC9iyRSEq6QT9B66b+
 DrvzHF45ksCD7CJ9yR9MqC0edXjY8c4BWghGZ7lRbLjJ6eda2k7YRfvShDAaXJ0zN5kQJDJC4Oc
 mkdheDCa90MYGBmMX/L1t0Lv4xrRKk2X9N2Fi6E90NGV6zvtDiAjkxRdrw4SvMBJbsGVhF6F/fZ
 R/H8mWc1DGhi/QfwOCrayadwmu8lj8T+1vqnrATKspOahnZssQxjqsjImsBrA4ITEVmRlAwx3fS
 ph5s2VjuIv9SSyHUeaVEecJL/C4SbhA9jOUcvSekvdSeKnY+ra2thyF7gXk4YcWbn0evd+kAsqi
 sw4u8DDTbJNxnoVYIfKXrQOha4C4GFT4mbtqXK2mHX/zXhxQjwq13TYmPN+a6FJHU6A9EFME+Iu
 ONCtLvPVK/jdlkm1vWoXDQPADtlSQIsvKGb6sUu48Jw/wza/ClidjJsuMlC2nBJSZm536/wRrt0
 621VB5P0g3W0Wfv3UAhe9fEYdOgvv4AI9r2CDz2UT253TPwEMRya15JCXiNwrBbSH6HKF0ftmCi
 slExneWK4lquKajDeYqjx0gTKjvs1dtZmK+sCfD6FnrMo9I0fBE4KaKB7zsif6HmLtkep+0EjY8
 sKqFS8uXelSOZKz1qH4o9QzXXC6CIwAj2gGPbox6TfoR4/xSp+XyeFZw/cqsxSvQvBu4MLY5EoM
 67kca6YZcTryN6CUOFlOfILS6YOr3scQ==
X-Received: by 2002:a05:6820:221a:b0:71a:f5b7:e0c1 with SMTP id
 006d021491bc7-71c623fecd4mr8625400eaf.74.1797344004294; 
 Tue, 15 Dec 2026 06:13:24 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa2f2e70sm1766941eaf.12.2026.12.15.06.13.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:13:23 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Yuho Choi <oss.patchbox@gmail.com>, 
 Vencislav Atanasov <user890104@freemyipod.org>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <64a755bf-46a1-47ee-84e9-76934e8608ff@gmx.de>
References: <64a755bf-46a1-47ee-84e9-76934e8608ff@gmx.de>
Subject: Re: Pull request efi-2027-01-rc5
Message-Id: <179734400335.254654.17091344715251183212.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 08:13:23 -0600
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 16:45:05 +0100, Heinrich Schuchardt wrote:

> The following changes since commit 496cb67596cf83a0c75a9ccf138c6fb4069c730f:
> 
>    Merge tag 'mmc-for-2027-01-rc4' of
> https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc (2026-12-08
> 11:55:32 -0600)
> 
> are available in the Git repository at:
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


