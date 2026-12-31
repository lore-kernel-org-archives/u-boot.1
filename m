Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BC8606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 15:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=itrbMNgw;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=R9umTHBM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 245C460661;
	Thu, 31 Dec 2026 15:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ms4p6S4XhQ-W; Thu, 31 Dec 2026 15:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 76CB6606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730579;
	b=nyNZyxIpwHFYww9TwFb4GyJBj2r80NkfagpCXC9uyE+k26K3DGZ9Zule5XVQrA7+R5A/
	 OlUfIb4l5Yqk6WKcMCI682ZUhmPU/fm9JiioS79J2cN44UgdqQYHzp0FOmBK14c4vRNf6
	 kGtW1XHBOeUqZUJa3adwBWEJrOP5u4mRvH3poUKqtl0l86b3tF8A5TzovPqjaJZ4e1YYK
	 4WoCayqVFnpfcg49igdutj7l/1XVHkcFCkNev8hW8SFcM1NlgUaICXfuZ4ifD4JHNK7Q0
	 wHroiZjoyIUhIv2Z/bwxwFGaLaIi46phSjTsLD6l/cw3pkqzVwKbL45ansKx6fwLROg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i9Klok9spgZyYrq2hV3rMIiNCmZr1mB8sjQ5ompkJcA=;
	b=qeYEizIjcfbiGiGXBRJ6p07KREWmjfrj5c43mwDY2h5wN4NiT6ILrkqDYrJPYNMis2NQ
	 ZVCd+x1tM72Zr8fZ0YmGDDkbTD2bMkcf4zcavlMhDuQMqNgo+//uj6N/D+Zo94a6x74L1
	 DTbNutbPqmiDBvfsO+TtdEmwKXmJCnCSZan4bzHlk4FjSu29N96aLHlDtIIlueBSYuxi8
	 YXo3Xg3gx11e3spZuceomO1W7UhMRz07CH5F4UrYLhgmc7f8jDcLUsM46eLQ1YOGxdTv1
	 jYp4rwBqXfv5qSr5jUWzpcZeR5JiRnTmjR4yBRceXIaF81uNomUYHpy9PIzvud4GRPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798730579;
	bh=i9Klok9spgZyYrq2hV3rMIiNCmZr1mB8sjQ5ompkJcA=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=itrbMNgwEccB21sSa0xiS2ZzutCEoprwVSzADgSulqA1/eLq/bj/Lq9NfCXObppEE
	 DyZK2V9kWeWkLuA1kVXA9UNIE224AIb4pHYlUDVdLH3ZCidIl2Ry9tGUIdfb2NfDNO
	 dnlgXGr0iBYfS86K/8XOooNVqRXeIO095krMHH5jhWErH9S3uBTPKQaaagF3UC5VBs
	 pIkh8W2ZHCuZG1c95hEHXjyfdFaZ5UkuNsNLRgVNEPHfj+jIg+3lwCBZ2IKGojxysy
	 vd9AKE+zONOSj/lbI+b3t2ya+EvLMYByv+JiT5Ik8KZRdA7Hc1ogtt4ItymdEtOCpC
	 vDZpvjUGbbv+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76CB6606EC;
	Thu, 31 Dec 2026 15:22:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 697653C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 66DB880BA9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLzvio8Xii4d for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 15:22:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B435B807B3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=R9umTHBM
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B435B807B3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:57 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-8665653f0b6so5803553a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 07:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798730576; x=1799335376;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i9Klok9spgZyYrq2hV3rMIiNCmZr1mB8sjQ5ompkJcA=;
 b=R9umTHBMaWs8C0uXQV3NAci7Ja7rOvidEy6YE2aWVy0zLMpvrFhDglLV/QxOYeP4Hm
 TguqbE63iZ6bQTdXX/fUrWjJyj2UNOHe0ZPUnxctRjdLdf2WnBmF09kyrGx5lRgne2qO
 M/IU6Y78LkIc3FQrYwvgTh1391p08qB+ReZCk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798730576; x=1799335376;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=i9Klok9spgZyYrq2hV3rMIiNCmZr1mB8sjQ5ompkJcA=;
 b=I7DO1JhXTXLJDb4xEaYi8EKXQd7/+HpSfYmlLFWFEpaUt0mcDd8j8FJzCqoFd8AsKF
 Yq0T0FXFkkQLfc49DuWQ/CJqgBnrRJQpmxErFKMQLBQ+1wcu1q87Y77aZoPzu3l+66Ty
 fCiblk4DpcG+n9jhIs84dixjOL0ImZA5Bh9198DrjDmMGKSrU7ufNJcN4yUW9MSNQk7E
 CMg2e/3BpTXBBhDJV6Xt2lgYCVRTM2d0V2K3Q2Ap4ujSweZQZ4h28j3jtLnJKKUCGnJR
 MLKN3pEzotpGwVlPaalOTWs0rL9rDr/TwANI+990lDta/Cz5zuhb31qYAWixN6xzS1wV
 q72g==
X-Gm-Message-State: AB4q+uGqgRWXObY1bNvSYew8ffkPV6l4wGFMR53UnT5axynBsac/qgjF
 QjxPnQn7JYNAARWC2s5MHLcca95J5PUhO0X7yINbcAPZpzbg7AzM6D07V2s9amOwBBWTkTe+964
 +etJCTPc6yQ==
X-Gm-Gg: AZFdTZfXa3QstoG4CHpCjWssbtBitOhd0yOl9Xc9ARIWNuVJ9xFGoSAtogHToPtTXdm
 YZmTmSrxjPBXlptQNVAUKQ+SKyq2ApKlZnp+PjdN+ueigsm1ixSNNTUNcntNbqOcrScBwqgcwL+
 kDU73xoRDskjd1LSQiMTShSJDl1QYto3D0j2zPlzM1hEzp3VIbEQOGuMpErQOEeL0XYdmgEKwMR
 fNga1z8AQxWP+9erFq8LiOIftAupgBUlZ3vYWUUDTTL4NsG7U3w7W60c5u4sq7vPRkN3AIHg3sQ
 G5aMhwVAeF3a4BkEPLLVok/HaSEVSiavc6aiyByRgVAzuobnjtTFZdiG6PmQ+QzV7hZsi5jqanV
 ylF7UKmJ1ALBUvrZTylNiH/rHZSMlF0VHRAJCnBvDrK9EIeJIsZssm+pgDJBG1g/NKDUp/NKEsn
 8IVyM7zmYUfEhhbbxcnWJ9ajiQXDPAMoOFBrQqR45xOJciClfewKHs7Wg3ie6K863kcAwXuQij8
 6gtP2rF+4JEMvM9z0gDdhpuWyCQQ4E+tRwCLEEWvTkW31QC5X77OeIcz6p/m47KdowRiVHcTl83
 cgFXZxJGhmZdf3oNA97n6FUGkImxKa0JUcmjSPDdWmjV0qOjgnCEKP5lprpclGvPnBtOZ8D4yS6
 +rLTHHI7nW5agvwrJIN9IIohnsfnd1qVkG4MKiadWrGonRJBiH0aWupi05yxpdGDBOELo5dMhUQ
 cJQTN5hyKc+4OmZ34SY43K0BS7i1uTs22d5NFQaNFuf+lrOogwXSc=
X-Received: by 2002:a05:6830:640b:b0:866:c6c2:b2b6 with SMTP id
 46e09a7af769-866c6c2b373mr15812302a34.15.1798730576478; 
 Thu, 31 Dec 2026 07:22:56 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm35274744a34.4.2026.12.31.07.22.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 07:22:56 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
In-Reply-To: <20261219221453.2285884-1-trini@konsulko.com>
References: <20261219221453.2285884-1-trini@konsulko.com>
Subject: Re: [PATCH 0/2] Azure CI: Add and consistenly use "set -e"
Message-Id: <179873057592.354287.4670133864147927583.b4-ty@konsulko.com>
Date: Thu, 31 Dec 2026 09:22:55 -0600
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 16:12:39 -0600, Tom Rini wrote:

> Hey all,
> 
> Recently a problem cropped up because while CI was showing as passing in
> Azure, it was failing Gitlab and upon investigation, the build failed
> but the job succeed in Azure. This is because jobs in Azure do not
> default to "set -e" while Gitlab does. And, most Azure jobs had been
> taking this in to account, but not all. This small series adds "set -e"
> where missing, and then uses in a consistent location on jobs which did
> not already do that.
> 
> [...]

Applied to u-boot/main, thanks!

[1/2] Azure CI: Add missing "set -e" in some jobs
      commit: 7874b9bd448d7e117abe95563077b8f5631ad1d6
[2/2] Azure CI: Consistently use "set -e" and not "set -ex"
      commit: 683eec96249809489da47c87efb919d0105086e1
-- 
Tom


