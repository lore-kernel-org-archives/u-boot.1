Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60153606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zsojjGYN;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=oeAIoTfm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 323B460669;
	Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OsORMb0TBsc3; Sat, 19 Dec 2026 14:50:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82ECD60662
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691835;
	b=nYDml7fBfCSySeH83uS90kQI18NrE6TNsWTdatYHYLKXw4P56Pa85rd0XAEm3srFOleh
	 IGTIWiWioYeMSBf9U1WneYqr6Cdncw46E+J4BS8U2RBmKIdMK0t8xJOq6pgp2muzCSnMA
	 OgyW5cnh2y5FTDfs1AQS3bFPjZoL2bwopgb1O/NXE1F1RVByPxcmyG0HH/FN3NsZqHxY8
	 UwuNiJ8X/ZtpA7yMaL08d59ypNclajF9EUs/yP+HoBDQR1U2KAEcQTtdd3OipnwjwGAZy
	 3WleLU747UKjzvofw3GKjJYbYLNIf6AisYQnV964W08UtwD87pln8r8950Zjq8dtkAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691835;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZK26ySugd2FcH+irwhYwXtICEKVz9ME6lOdhouYPMYs=;
	b=DazoyVr2H9nSQpxSpRz2ZdZEdh1Igsk+enrHW0PkHbjw4FR3vOP37xrdTiffNM00aeF7
	 y2yV2PhCsUFRLEZDVWFgBKJBrO0A3bjQo3vZTu39Z98IjEaxHjO0ev33ewK2XvCOQ5yZB
	 /0vgAMP/oe+nH7n9mAtdd1+X8x6HejhOi2lVGjMV6XeVNmvL176nmivLvBjJ/NsmzwuUd
	 Vqp9P6CwNjhlkE1n/+RJL9hg7XTPpI7E9vEPkfFC3MkUJkmtxf1w54PeJokCpw/rsjkhn
	 gwPzed5+5vkMB8RRpSpp02yLQlzO/9u8z2A++NlopAShpoU0ipbJVquFUfB53jcxtwA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691835;
	bh=ZK26ySugd2FcH+irwhYwXtICEKVz9ME6lOdhouYPMYs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zsojjGYNLXFvsIB8ptNls2M0CHYyaJqFEEEDYspRGUkOKqJQ2jJFQADZDFSVBqQ85
	 Fvscb+SOa3R+li/VF4rcYFLxN/rHQULWYaW9IrZ5JZKaMEkd5G/egnHWzILnkW+5vZ
	 /UI2ppb/6HcNoflGbgtdUG5SglinQCjMaVA15Gg3TdmPRPyGe+AI7lHjdGWnlJ28W3
	 ZI2ULX1oFSvMC66rK0i644uCR/efwZwmpgVJhJLC/8i4Xss3BFqMVTqIKBVoj0snuc
	 zQS+uOj34QnN1S77o9uYPWGbR1foBPHcefwXFTsjOIfP1fyZ9BxJ6X50neunwANmeD
	 8AZkYdp+Vsp5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 82ECD60662;
	Sat, 19 Dec 2026 14:50:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 23DC5F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 210DE400B5
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v7obhXQqY3nN for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:50:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6805340063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=oeAIoTfm
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6805340063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:33 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-51f2e9e6987so862626b6e.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797691832; x=1798296632;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZK26ySugd2FcH+irwhYwXtICEKVz9ME6lOdhouYPMYs=;
 b=oeAIoTfmPY+14PiVlYGWp6SyOhDmMDUpt+4O9gceSLneAE3/1h/Tmh13hQanTIOOMN
 ZNduxRzqf3uT4VRbIxAOOPaRcIMoY/dXFhgN1RDywv0WWXFf0CChfhrIwm2GZYeltWvJ
 WMTZhK6ZYVmzsjXVKXnOt3O/eIUYAwYcRUG9o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691832; x=1798296632;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZK26ySugd2FcH+irwhYwXtICEKVz9ME6lOdhouYPMYs=;
 b=qrmTKD6zy+sFEdmDR5ptlnNtCWmphmuNaB920IEHM3OMHy/Af9daMUmYVfk4hCIayS
 6DRPCMWmnabDod2TEAldwjaVm2XS/ZGDteWoGHTRYbbxzRklJrWZFE/3DbBUQuFCsVMg
 nyne7VKn/pgjfAaBYTGi7AdP3BubIyVKEHGs8Fp/5qoOkJnMGiPhJsynPTf8OOxfua8o
 hNr285dR9m+snqAqG/c/0HcSOUsSNhYKRXdgwu6lXuoBzQcyruYwRgADjcMwYgcADa4t
 0cPMgPRuuN37GxkSnghI0Zeg2sFYNBSztm4bEg4V3CZak4YoZuTKY7JPWPMPCIFVJxST
 4yDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG3mBFGqyzcMhncUE/6vZjkTwWT4FB6EjuO/cwVURYTZQBvZVzb9ot1gg4uxwS1kmZl+iiSswI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGSPUKBdkMI5JNizH5m4G9ifFkzvQ0yCrPu/oCQTZT5vUehWBtw
 /lmMr5kfmwl9EIql0WZRF2l1cUNKYwR+8qLMpRGJgz8zs0AHq6bRj+ie4tOA5UuD5a+EZwM2qzh
 hOytEWvLwgr1U
X-Gm-Gg: AZFdTZeOGT59p3G3FTmrX1TYi3a+hvd9KD+Z+gMuwwDNW6DyLVkelr/Q71+to9O5VjD
 5pm686Gq6YB62i5xoKBmuHqXlXxjTnKmOsxwVFGjBh7HEw9Y5c8Kyw4QlpJdx4e8KTwkUT4SttD
 qQgcO0LeMD59OnGv3TQNcZGs2slA4fsoLZ3AzkMb0Cpjh0NNL96nzW0wPlwfjgl0ZYl6XnR17eO
 mASUndOW7CQSKPtbLYVlS2TncUXNdc/6DXZ2aw5vEpcfV3xAQiNpRXNAioInS0FzekOsT2dd+CM
 JKaJhroYat2AXg1KGvt6kABh0mH5dRS1hLORM0l/fFZuoLeqbALZbVabZKG2QsQom2FKzMOeqQe
 KGrj2iBZwGAqGzXNlVHwf9MnpklJKRwxUPIjAzhN5robYji6KvfGCDrkW24WmoNt0SMLRE22WHg
 pxxsv30XC9ip6V8hRPIA3xhHISYIeyiihR3p6CIeJCurlXKXNHLODiTaZm1aWCblPGVWoEMHGxr
 5addW2vLOIhs3h5kaQgKY9bq6CR3ZCO6cpsiSOrBU38UZX1y+STv8J5SvCj+DUtq37QSsPwnr6L
 vtbtGP/WC7UeyoiZzNKu7UrHLXNItKgouqaaMDWOtjZJ93Jp9ufC9vsLF7CWjgXh3VaZptuTVbA
 m56gHDxEsESvWq1DtleCzVBcpd65EdHuDQXGkGgQzmyYw59U/9yxUo8bZIuNH2S34DgRN/TIpre
 KPDipHyuq62QxTv7iqxS7AKcXSDzKZaCfjxDU9B/9d4mXSN3ZVky8=
X-Received: by 2002:a05:6808:2e4f:b0:575:39f9:df8b with SMTP id
 5614622812f47-5853e674732mr1132396b6e.1.1797691832144; 
 Sat, 19 Dec 2026 06:50:32 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm1323205b6e.8.2026.12.19.06.50.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:50:31 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: linux-bsp@toradex.com, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207151342.327508-1-francesco@dolcini.it>
References: <20261207151342.327508-1-francesco@dolcini.it>
Subject: Re: [PATCH v1] board: toradex: Add linux-bsp@toradex.com to
 MAINTAINERS file
Message-Id: <179769183104.2134190.15097910157658696790.b4-ty@konsulko.com>
Date: Sat, 19 Dec 2026 08:50:31 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 16:13:40 +0100, Francesco Dolcini wrote:

> Add linux-bsp@toradex.com to all the Toradex boards MAINTAINERS file.
> 
> 

Applied to u-boot/next, thanks!

[1/1] board: toradex: Add linux-bsp@toradex.com to MAINTAINERS file
      commit: 508d7978422c2708eb75f8bc747d0ff55bb13a93
-- 
Tom


